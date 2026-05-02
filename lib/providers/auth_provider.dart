import 'package:flutter/foundation.dart';

import '../core/enums/user_role.dart';
import '../core/models/user_model.dart';
import '../services/auth_service.dart';

/// Auth Provider for app-wide authentication state.
/// [Firebase Auth]: Listen to authStateChanges stream for reactive auth state.
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoggedIn => _authService.isLoggedIn;
  UserRole? get currentRole => _authService.currentRole;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AuthProvider() {
    _initializeAuthListener();
  }

  /// Initialize listener for Firebase Auth state changes
  void _initializeAuthListener() {
    _authService.authStateChanges().listen((firebaseUser) async {
      if (firebaseUser == null) {
        _user = null;
        _authService.cachedRole = null;
        notifyListeners();
      } else {
        // Fetch user data from Firestore
        final userData = await _authService.getUserById(firebaseUser.uid);
        if (userData != null) {
          _user = userData;
          _authService.cachedRole = userData.role;
        } else {
          // User exists in Auth but not in Firestore yet
          _user = UserModel(
            id: firebaseUser.uid,
            email: firebaseUser.email ?? '',
            name: firebaseUser.displayName ?? '',
            role: UserRole.customer,
            phone: firebaseUser.phoneNumber,
          );
          _authService.cachedRole = UserRole.customer;
        }
        notifyListeners();
      }
    });
  }

  /// Fetch and cache the current user's role
  Future<void> fetchUserRole() async {
    await _authService.fetchAndCacheRole();
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final result = await _authService.login(email, password);
      if (result != null) {
        _user = result;
        // Force the cached role to match the login result
        _authService.cachedRole = result.role;
        print('DEBUG LOGIN: AuthProvider login result role: ${result.role}');
        print(
          'DEBUG LOGIN: AuthProvider cachedRole set to: ${_authService.cachedRole}',
        );

        // Explicitly re-fetch from Firestore to ensure consistency
        await _authService.fetchAndCacheRole();
        print(
          'DEBUG LOGIN: After fetchAndCacheRole, cachedRole: ${_authService.cachedRole}',
        );

        // Set it again to ensure it's correct
        _authService.cachedRole = result.role;
        print('DEBUG LOGIN: Final cachedRole: ${_authService.cachedRole}');

        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Invalid email or password';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Signup - role defaults to 'customer'
  /// Admin and Seller users should be created through Firebase Console or setup script
  Future<bool> signup({
    required String email,
    required String password,
    required String name,
    UserRole role = UserRole.customer,
    String? phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final result = await _authService.signup(
        email: email,
        password: password,
        name: name,
        role: role,
        phone: phone,
      );
      if (result != null) {
        _user = result;
        _authService.cachedRole = result.role;
        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Email already registered';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    await _authService.logout();
    _user = null;
    _authService.cachedRole = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Get all users from Firestore (admin function)
  Future<List<UserModel>> getAllUsers() async {
    return await _authService.getAllUsers();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
