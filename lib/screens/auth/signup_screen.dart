import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_theme.dart';
import '../../config/theme/design_system.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/footer.dart';

/// Signup / Register page - Professional e-commerce authentication
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to the Terms & Conditions'),
          backgroundColor: DesignSystem.error,
        ),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.signup(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim().isEmpty
          ? null
          : _phoneController.text.trim(),
    );
    if (!mounted) return;
    if (success) {
      context.go('/role-selection');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        backgroundColor: DesignSystem.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: DesignSystem.white),
          onPressed: () => context.go('/'),
        ),
        title: const Text(
          'Create Account',
          style: TextStyle(
            color: DesignSystem.white,
            fontWeight: DesignSystem.fontWeightMedium,
          ),
        ),
      ),
      body: auth.isLoading
          ? const LoadingIndicator(message: 'Creating account...')
          : SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Main Form Content
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 24,
                        vertical: isMobile ? 16 : 24,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: DesignSystem.spacing8),
                            _buildWelcomeSection(),
                            const SizedBox(height: DesignSystem.spacing24),
                            if (auth.error != null) ...[
                              Container(
                                padding: EdgeInsets.all(
                                  isMobile
                                      ? DesignSystem.spacing12
                                      : DesignSystem.spacing16,
                                ),
                                decoration: BoxDecoration(
                                  color: DesignSystem.errorLight,
                                  borderRadius: BorderRadius.circular(
                                    DesignSystem.radiusMedium,
                                  ),
                                  border: Border.all(
                                    color: DesignSystem.error,
                                    width: 0.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.error_outline,
                                      color: DesignSystem.error,
                                      size: 20,
                                    ),
                                    const SizedBox(
                                      width: DesignSystem.spacing12,
                                    ),
                                    Expanded(
                                      child: Text(
                                        auth.error!,
                                        style: TextStyle(
                                          color: DesignSystem.error,
                                          fontSize: DesignSystem.fontSize14,
                                          height: 1.4,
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
                            _buildFormFields(isMobile),
                            const SizedBox(height: DesignSystem.spacing16),
                            _buildTermsCheckbox(isMobile),
                            const SizedBox(height: DesignSystem.spacing24),
                            _buildSignupButton(),
                            const SizedBox(height: DesignSystem.spacing24),
                            _buildDivider(),
                            const SizedBox(height: DesignSystem.spacing24),
                            _buildLoginLink(),
                            SizedBox(height: isMobile ? 32 : 48),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Footer - Always at bottom
                  const Footer(),
                ],
              ),
            ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create Your Account',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: DesignSystem.fontWeightBold,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing8),
        Text(
          'Join us and start shopping today',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields(bool isMobile) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: 'Full Name',
            hintText: 'Enter your full name',
            prefixIcon: const Icon(Icons.person_outline),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 12 : 16,
            ),
            isDense: isMobile,
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your name';
            }
            if (value.length < 2) {
              return 'Name must be at least 2 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: DesignSystem.spacing16),
        TextFormField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: 'Email Address',
            hintText: 'Enter your email',
            prefixIcon: const Icon(Icons.email_outlined),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 12 : 16,
            ),
            isDense: isMobile,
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
            hintText: 'Create a password',
            prefixIcon: const Icon(Icons.lock_outline),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 12 : 16,
            ),
            isDense: isMobile,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: IconButton(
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
                constraints: const BoxConstraints(),
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: DesignSystem.spacing16),
        TextFormField(
          controller: _phoneController,
          decoration: InputDecoration(
            labelText: 'Phone Number',
            hintText: 'Enter your phone (optional)',
            prefixIcon: const Icon(Icons.phone_outlined),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 12 : 16,
            ),
            isDense: isMobile,
          ),
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox(bool isMobile) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: _agreedToTerms,
            onChanged: (value) {
              setState(() {
                _agreedToTerms = value ?? false;
              });
            },
            activeColor: DesignSystem.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        const SizedBox(width: DesignSystem.spacing12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: RichText(
              text: TextSpan(
                text: 'I agree to the ',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontSize: isMobile ? 13 : 14,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      color: DesignSystem.primary,
                      fontWeight: DesignSystem.fontWeightMedium,
                      fontSize: isMobile ? 13 : 14,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                  TextSpan(
                    text: ' and ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                      fontSize: isMobile ? 13 : 14,
                    ),
                  ),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: DesignSystem.primary,
                      fontWeight: DesignSystem.fontWeightMedium,
                      fontSize: isMobile ? 13 : 14,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignupButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _handleSignup,
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.primary,
          foregroundColor: DesignSystem.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radiusMedium),
          ),
        ),
        child: const Text(
          'Create Account',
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
        Expanded(child: Divider(color: AppTheme.borderColor, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing12,
          ),
          child: Text(
            'OR',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontWeight: DesignSystem.fontWeightMedium,
              fontSize: DesignSystem.fontSize12,
              height: 1.5,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppTheme.borderColor, height: 1)),
      ],
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: 'Already have an account? ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
            height: 1.5,
          ),
          children: [
            TextSpan(
              text: 'Sign In',
              style: const TextStyle(
                color: DesignSystem.primary,
                fontWeight: DesignSystem.fontWeightMedium,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => context.push('/login'),
            ),
          ],
        ),
      ),
    );
  }
}
