// lib/screens/auth/login_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../data/models/user_model.dart';
import '../../services/session_manager.dart';

/// Login screen matching the Figma design.
///
/// Green gradient header → white card form → Login / Nafath buttons.
/// ID field = National ID number.
class LoginScreen extends StatefulWidget {
  final bool isBeneficiaryLogin;
  const LoginScreen({Key? key, this.isBeneficiaryLogin = false}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final password = _passwordController.text;

    // "b" password shortcut for Beneficiary
    if (password == 'b' || widget.isBeneficiaryLogin) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      setState(() => _isLoading = false);

      SessionManager.instance.setUser(UserModel(
        id: '99',
        firstName: widget.isBeneficiaryLogin ? 'Assigned' : 'Test',
        lastName: 'Beneficiary',
        email: 'beneficiary@example.com',
        phone: '+966500000000',
        nationalId: _idController.text.isNotEmpty ? _idController.text : '0000000000',
        accountType: AccountType.beneficiary,
      ));

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.mainShell,
        (route) => false,
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // TODO: Replace with real auth repository call
    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;
    setState(() => _isLoading = false);

    // Set mock user as normal account
    SessionManager.instance.setUser(UserModel(
      id: '1',
      firstName: 'Sundus',
      lastName: 'Ahmed',
      email: 'sundus@example.com',
      phone: '+966501234567',
      nationalId: _idController.text,
      accountType: AccountType.normal,
    ));

    // Navigate to main app shell
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRouter.mainShell,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Build a custom title widget so the Arabic app name uses Amiri Quran font.
    final titleWidget = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'WELCOME TO',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          widget.isBeneficiaryLogin ? 'BENEFICIARY LOGIN' : AppConstants.appName,
          style: TextStyle(
            fontFamily: widget.isBeneficiaryLogin ? null : 'Amiri Quran',
            color: Colors.white,
            fontSize: widget.isBeneficiaryLogin ? 22 : 20,
            fontWeight: FontWeight.w800,
            letterSpacing: widget.isBeneficiaryLogin ? 1.2 : 0,
            height: 1.0,
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: CustomAppBar(
        titleWidget: titleWidget,
        showBackButton: false,
      ),
      body: Stack(
        children: [
          // Decorative triangle at bottom-right
          Positioned(
            right: -40,
            bottom: -40,
            child: ClipPath(
              clipper: _TriangleClipper(),
              child: Container(
                width: 220,
                height: 220,
                color: AppColors.greenDark,
              ),
            ),
          ),

          _buildFormCard(),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // National ID
                CustomTextField(
                  label: 'ID',
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  prefixIcon: const Icon(Icons.badge_outlined,
                      color: AppColors.textHint, size: 20),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your National ID';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 4),

                // Password
                CustomTextField(
                  label: 'Password',
                  controller: _passwordController,
                  isPassword: _obscurePassword,
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textHint, size: 20),
                  suffixIcon: GestureDetector(
                    onTap: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    child: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textHint,
                      size: 20,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),

                // Forgot Password
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRouter.forgotPassword);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 30),
                    ),
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Login button
                CustomButton(
                  text: 'Login',
                  isLoading: _isLoading,
                  hasShadow: true,
                  onPressed: _handleLogin,
                ),
                const SizedBox(height: 16),

                // OR divider
                if (!widget.isBeneficiaryLogin) ...[
                  Row(
                    children: [
                      Expanded(child: Divider(color: AppColors.divider)),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: AppColors.textHint,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: AppColors.divider)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Login with Nafath
                  CustomButton(
                    text: 'Login with Nafath',
                    isOutlined: false,
                    hasShadow: false,
                    backgroundColor: AppColors.greenMuted,
                    textColor: AppColors.textOnPrimary,
                    onPressed: () {
                      // TODO: Implement Nafath authentication
                    },
                  ),
                  const SizedBox(height: 20),
                ],

                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have account?",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context, 
                          AppRouter.register,
                          arguments: widget.isBeneficiaryLogin ? {'isBeneficiary': true} : null,
                        );
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.only(left: 4),
                        minimumSize: const Size(0, 30),
                      ),
                      child: const Text(
                        'Register',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),

                // Beneficiary register link
                if (!widget.isBeneficiaryLogin) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Are you a beneficiary?',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRouter.beneficiaryLogin);
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.only(left: 4),
                          minimumSize: const Size(0, 30),
                        ),
                        child: const Text(
                          'Beneficiary',
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Simple triangle clipper used as decorative background element.
class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.moveTo(0, size.height);
    p.lineTo(size.width, size.height);
    p.lineTo(size.width, 0);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}