import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/enums/user_role.dart';
import '../core/models/user_model.dart';

/// Firebase Auth Service for authentication and user management.
///
/// [Firebase Auth]: Handles email/password authentication
/// [Firestore]: Stores user profiles and roles in users/{userId} collection
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get the users collection reference
  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  /// Returns current logged-in user from Firebase Auth
  UserModel? get currentUser {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;
    // Note: Role will be fetched from Firestore asynchronously
    return UserModel(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      name: firebaseUser.displayName ?? '',
      role: UserRole.customer, // Default, will be overridden after fetch
      phone: firebaseUser.phoneNumber,
    );
  }

  /// Returns true if user is logged in
  bool get isLoggedIn => _auth.currentUser != null;

  /// Returns user role for route guards. Cached after first fetch.
  UserRole? cachedRole;

  UserRole? get currentRole => cachedRole;

  /// Fetch and cache the current user's role from Firestore
  Future<void> fetchAndCacheRole() async {
    if (_auth.currentUser != null) {
      cachedRole = await currentUserRole;
    }
  }

  /// Internal method to get user role from Firestore
  Future<UserRole?> get currentUserRole async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;

    try {
      final doc = await _usersCollection.doc(firebaseUser.uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        print('DEBUG: Firestore user doc data: $data'); // Debug log
        print('DEBUG: Role field value: ${data['role']}'); // Debug log
        return UserRole.values.firstWhere(
          (e) => e.name == data['role'],
          orElse: () => UserRole.customer,
        );
      }
    } catch (e) {
      print('DEBUG: Error fetching role: $e'); // Debug log
      // If error fetching role, default to customer
      return UserRole.customer;
    }
    print('DEBUG: No user doc found, defaulting to customer'); // Debug log
    return UserRole.customer;
  }

  /// Login with email and password
  /// [Firebase Auth]: signInWithEmailAndPassword()
  /// [Firestore]: Fetch user document for role and profile
  Future<UserModel?> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) return null;

      // Fetch user role from Firestore
      final userDoc = await _usersCollection.doc(credential.user!.uid).get();

      UserRole role = UserRole.customer;
      String name = credential.user!.displayName ?? '';
      String? phone = credential.user!.phoneNumber;

      if (userDoc.exists) {
        final data = userDoc.data()!;
        print(
          'DEBUG LOGIN: Firestore doc found for user: ${credential.user!.uid}',
        );
        print('DEBUG LOGIN: Role field value: ${data['role']}');
        role = UserRole.values.firstWhere(
          (e) => e.name == data['role'],
          orElse: () => UserRole.customer,
        );
        print('DEBUG LOGIN: Parsed role: $role');
        name = data['name'] ?? name;
        phone = data['phone'] ?? phone;
      } else {
        print(
          'DEBUG LOGIN: No Firestore doc found for user: ${credential.user!.uid}',
        );
      }

      return UserModel(
        id: credential.user!.uid,
        email: credential.user!.email ?? email,
        name: name,
        role: role,
        phone: phone,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  /// Signup with email, password and name
  /// [Firebase Auth]: createUserWithEmailAndPassword()
  /// [Firestore]: Create users/{uid} document with role (default: customer)
  Future<UserModel?> signup({
    required String email,
    required String password,
    required String name,
    required UserRole
    role, // Kept for API compatibility, but will be ignored for regular signup
    String? phone,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) return null;

      // Set display name in Firebase Auth
      await credential.user!.updateDisplayName(name);

      // Create user document in Firestore with default role as customer
      await _usersCollection.doc(credential.user!.uid).set({
        'id': credential.user!.uid,
        'email': email,
        'name': name,
        'role': UserRole.customer.name, // Always customer for signup
        'phone': phone,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        role: UserRole.customer, // Always customer for signup
        phone: phone,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  /// Register a user with a specific role (for admin/seller setup only)
  /// This should be called only from a trusted environment (e.g., Firebase Functions)
  /// or with proper admin verification
  Future<UserModel?> registerWithRole({
    required String email,
    required String password,
    required String name,
    required UserRole role,
    String? phone,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) return null;

      // Set display name in Firebase Auth
      await credential.user!.updateDisplayName(name);

      // Create user document in Firestore with specified role
      await _usersCollection.doc(credential.user!.uid).set({
        'id': credential.user!.uid,
        'email': email,
        'name': name,
        'role': role.name,
        'phone': phone,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        role: role,
        phone: phone,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  /// Logout from Firebase Auth
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Update user role in Firestore (admin function)
  Future<void> updateUserRole(String userId, UserRole newRole) async {
    await _usersCollection.doc(userId).update({
      'role': newRole.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get user by ID from Firestore
  Future<UserModel?> getUserById(String userId) async {
    try {
      final doc = await _usersCollection.doc(userId).get();
      if (doc.exists) {
        final data = doc.data()!;
        return UserModel.fromJson(data);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  /// Get all users from Firestore (admin function)
  Future<List<UserModel>> getAllUsers() async {
    try {
      final snapshot = await _usersCollection
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return UserModel.fromJson({...data, 'id': doc.id});
      }).toList();
    } catch (e) {
      return [];
    }
  }

  /// Delete user from Firestore (admin function)
  /// Note: To delete from Firebase Auth, use Firebase Console or Admin SDK
  Future<bool> deleteUser(String userId) async {
    try {
      await _usersCollection.doc(userId).delete();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Stream of auth state changes
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  /// Handle Firebase Auth errors
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Wrong password';
      case 'email-already-in-use':
        return 'Email already registered';
      case 'invalid-email':
        return 'Invalid email address';
      case 'weak-password':
        return 'Password is too weak';
      case 'operation-not-allowed':
        return 'Operation not allowed';
      case 'user-disabled':
        return 'User account is disabled';
      default:
        return 'Authentication failed: ${e.message}';
    }
  }
}
