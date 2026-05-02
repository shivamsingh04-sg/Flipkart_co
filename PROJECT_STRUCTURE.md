# Flipkart Clone - Project Structure & Documentation

## Complete Folder Structure

```
lib/
├── main.dart                    # App entry point, providers setup
├── app.dart                     # (Optional) App shell
├── config/
│   ├── theme/
│   │   └── app_theme.dart       # Theme, colors, typography
│   ├── constants/
│   │   └── app_constants.dart   # Route paths, app name
│   └── routes/
│       └── app_router.dart      # go_router config, redirect logic
├── core/
│   ├── enums/
│   │   └── user_role.dart       # Admin, Seller, Customer
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── product_model.dart
│   │   ├── category_model.dart
│   │   └── order_model.dart
│   └── utils/
│       └── mock_data.dart       # Dummy users, products, orders
├── services/
│   ├── auth_service.dart        # Placeholder auth (Firebase integration point)
│   └── cart_service.dart        # Cart state (Firestore integration point)
├── providers/
│   ├── auth_provider.dart       # Auth state (Provider)
│   └── cart_provider.dart       # Cart state (Provider)
├── screens/
│   ├── home/
│   │   └── home_screen.dart     # Landing page
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   └── role_selection_screen.dart
│   ├── products/
│   │   ├── product_list_screen.dart
│   │   └── product_detail_screen.dart
│   ├── cart/
│   │   └── cart_screen.dart
│   ├── checkout/
│   │   └── checkout_screen.dart
│   ├── orders/
│   │   └── orders_screen.dart
│   ├── profile/
│   │   └── profile_screen.dart
│   ├── admin/
│   │   └── admin_dashboard_screen.dart
│   └── seller/
│       └── seller_dashboard_screen.dart
└── widgets/
    └── common/
        ├── navbar.dart          # App bar with logo, cart, user menu
        ├── footer.dart          # Footer links
        ├── product_card.dart    # Product grid/list item
        └── loading_indicator.dart
```

## Page / Component List

| Page | Path | Auth Required | Role | Description |
|------|------|---------------|------|-------------|
| Home | `/` | No | - | Landing, hero, categories, featured products |
| Login | `/login` | No | - | Email/password login |
| Signup | `/signup` | No | - | Register with role selection |
| Role Selection | `/role-selection` | Yes | - | Choose role after signup |
| Product List | `/products` | No | - | Grid of products, category filter |
| Product Detail | `/products/:id` | No | - | Single product, add to cart |
| Cart | `/cart` | No* | - | Cart items, quantity, place order |
| Checkout | `/checkout` | Yes | Customer | Shipping address, order summary |
| Orders | `/orders` | Yes | - | Order history |
| Profile | `/profile` | Yes | - | User info, quick links |
| Admin Dashboard | `/admin/dashboard` | Yes | Admin | Stats, manage products/categories/users |
| Seller Dashboard | `/seller/dashboard` | Yes | Seller | My products, orders |

*Cart is accessible without login; checkout requires login.

## Routing Flow

```
                    ┌─────────────┐
                    │     /       │ (Home)
                    └──────┬──────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
   /products         /login             /signup
   /products/:id     /signup            /role-selection
   /cart
        │
        ▼ (if logged in)
   /checkout ─────► /orders
        │
        └──► /profile
                  │
    ┌─────────────┼─────────────┐
    │             │             │
    ▼             ▼             ▼
/admin/dashboard  /seller/dashboard  /orders
(Admin only)      (Seller only)      (Any logged-in)
```

## Role-Based Access Explanation

### Route Guards (Implemented in `app_router.dart`)

1. **Public Routes** (no auth): `/`, `/login`, `/signup`, `/products`, `/products/:id`, `/cart`
2. **Protected Routes** (auth required): `/checkout`, `/orders`, `/profile`, `/admin/*`, `/seller/*`
3. **Role-Specific Routes**:
   - `/admin/dashboard` → Only `UserRole.admin`
   - `/seller/dashboard` → Only `UserRole.seller`

### Redirect Logic

- If user visits protected route without login → redirect to `/login?redirect=<original_path>`
- If user visits `/admin/*` without admin role → redirect to `/`
- If user visits `/seller/*` without seller role → redirect to `/`
- If logged-in user visits `/login` or `/signup` → redirect to role-specific dashboard or home

### Firebase Integration Points (Comments in Code)

| Location | Firebase Service | Integration |
|----------|------------------|-------------|
| `auth_service.dart` | Firebase Auth | `signInWithEmailAndPassword`, `createUserWithEmailAndPassword`, `signOut` |
| `auth_service.dart` | Firestore | Fetch user document for role |
| `cart_service.dart` | Firestore | Sync cart with `users/{uid}/cart` |
| `mock_data.dart` | Firestore | Replace with Firestore queries for products, orders |
| `auth_provider.dart` | Firebase Auth | Listen to `authStateChanges` stream |

## Sample Dummy Login Credentials

| Role | Email | Password |
|------|-------|----------|
| **Admin** | `admin@flipkart.co` | `admin123` |
| **Seller** | `seller@flipkart.co` | `seller123` |
| **Customer** | `customer@flipkart.co` | `customer123` |

## Running the App

```bash
flutter pub get
flutter run
```

For web:
```bash
flutter run -d chrome
```

## Dependencies

- **go_router** – Declarative routing with redirect support
- **provider** – State management for auth and cart

## Next Steps (Firebase Integration)

1. Add `firebase_core` and `firebase_auth` packages
2. Initialize Firebase in `main.dart` before `runApp`
3. Replace `AuthService` with Firebase Auth calls
4. Add `cloud_firestore` for products, orders, users
5. Add Firestore security rules for role-based access
6. Replace `MockData` with Firestore queries
