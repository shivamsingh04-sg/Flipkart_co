import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../core/enums/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/loading_indicator.dart';

/// Login page - Professional e-commerce authentication
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.login(
      _emailController.text.trim(),
      _passwordController.text,
    );
    if (!mounted) return;
    if (success) {
      final role = auth.user?.role;
      _navigateToDashboard(role);
    }
  }

  void _navigateToDashboard(UserRole? role) {
    switch (role) {
      case UserRole.admin:
        context.go('/admin/dashboard');
        break;
      case UserRole.seller:
        context.go('/seller/dashboard');
        break;
      case UserRole.sales:
        context.go('/sales/dashboard');
        break;
      case UserRole.customer:
        context.go('/');
        break;
      case null:
        context.go('/');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final redirect = GoRouterState.of(context).uri.queryParameters['redirect'];

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        backgroundColor: DesignSystem.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: DesignSystem.white),
          onPressed: () => context.go(redirect ?? '/'),
        ),
        title: const Text(
          'Login',
          style: TextStyle(
            color: DesignSystem.white,
            fontWeight: DesignSystem.fontWeightMedium,
          ),
        ),
      ),
      body: auth.isLoading
          ? const LoadingIndicator(message: 'Signing in...')
          : SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(DesignSystem.spacing24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: DesignSystem.spacing24),
                        _buildWelcomeSection(),
                        const SizedBox(height: DesignSystem.spacing32),
                        if (auth.error != null) ...[
                          Container(
                            padding: const EdgeInsets.all(
                              DesignSystem.spacing12,
                            ),
                            decoration: BoxDecoration(
                              color: DesignSystem.errorLight,
                              borderRadius: BorderRadius.circular(
                                DesignSystem.radiusMedium,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: DesignSystem.error,
                                  size: 20,
                                ),
                                const SizedBox(width: DesignSystem.spacing12),
                                Expanded(
                                  child: Text(
                                    auth.error!,
                                    style: TextStyle(
                                      color: DesignSystem.error,
                                      fontSize: DesignSystem.fontSize14,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => auth.clearError(),
                                  icon: const Icon(Icons.close, size: 18),
                                  color: DesignSystem.error,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: DesignSystem.spacing16),
                        ],
                        _buildFormFields(),
                        const SizedBox(height: DesignSystem.spacing16),
                        _buildForgotPassword(),
                        const SizedBox(height: DesignSystem.spacing24),
                        _buildLoginButton(),
                        const SizedBox(height: DesignSystem.spacing24),
                        _buildDivider(),
                        const SizedBox(height: DesignSystem.spacing24),
                        _buildSignupLink(),
                        const SizedBox(height: DesignSystem.spacing32),
                        _buildDemoCredentials(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back!',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: DesignSystem.fontWeightBold,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing8),
        Text(
          'Sign in to continue shopping',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        TextFormField(
          controller: _emailController,
          decoration: const InputDecoration(
            labelText: 'Email Address',
            hintText: 'Enter your email',
            prefixIcon: Icon(Icons.email_outlined),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            }
            if (!value.contains('@')) {
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
        const SizedBox(height: DesignSystem.spacing16),
        TextFormField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            labelText: 'Password',
            hintText: 'Enter your password',
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          // TODO: Implement forgot password
        },
        child: const Text(
          'Forgot Password?',
          style: TextStyle(
            color: DesignSystem.textLink,
            fontWeight: DesignSystem.fontWeightMedium,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.primary,
          foregroundColor: DesignSystem.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
        ),
        child: const Text(
          'Sign In',
          style: TextStyle(
            fontWeight: DesignSystem.fontWeightMedium,
            fontSize: DesignSystem.fontSize16,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: AppTheme.borderColor)),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing16,
          ),
          child: Text(
            'OR',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontWeight: DesignSystem.fontWeightMedium,
              fontSize: DesignSystem.fontSize12,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppTheme.borderColor)),
      ],
    );
  }

  Widget _buildSignupLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: "Don't have an account? ",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
          children: [
            TextSpan(
              text: 'Sign Up',
              style: const TextStyle(
                color: DesignSystem.primary,
                fontWeight: DesignSystem.fontWeightMedium,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => context.push('/signup'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDemoCredentials() {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: DesignSystem.primarySurface,
        borderRadius: BorderRadius.circular(DesignSystem.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: DesignSystem.primary),
              const SizedBox(width: DesignSystem.spacing8),
              Text(
                'Demo Accounts',
                style: TextStyle(
                  color: DesignSystem.primary,
                  fontWeight: DesignSystem.fontWeightSemibold,
                  fontSize: DesignSystem.fontSize14,
                ),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing12),
          _buildCredentialRow('Admin', 'admin@demo.com', 'demo123'),
          const SizedBox(height: DesignSystem.spacing8),
          _buildCredentialRow('Seller', 'seller@demo.com', 'demo123'),
          const SizedBox(height: DesignSystem.spacing8),
          _buildCredentialRow('Customer', 'user@demo.com', 'demo123'),
        ],
      ),
    );
  }

  Widget _buildCredentialRow(String role, String email, String password) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            '$role: $email',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
          ),
        ),
        Text(
          password,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: DesignSystem.fontWeightMedium,
          ),
        ),
      ],
    );
  }
}
