// lib/screens/auth/forgot_password_screen.dart

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

import '../../widgets/custom_app_bar.dart';

import '../../widgets/custom_text_field.dart';

import '../../widgets/custom_button.dart';

class ForgotPasswordScreen extends StatefulWidget {

  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override

  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();

}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  bool _isSending = false;

  @override

  void dispose() {

    _emailController.dispose();

    super.dispose();

  }

  String? _validateEmail(String? v) {

    if (v == null || v.trim().isEmpty) return 'Please enter your email';

    final email = v.trim();

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    if (!emailRegex.hasMatch(email)) return 'Please enter a valid email';

    return null;

  }

  Future<void> _sendResetLink() async {

    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSending = true);

    // TODO: call real API / auth service here

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    setState(() => _isSending = false);

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text('If that email exists, a reset link was sent to ${_emailController.text.trim()}'),

      ),

    );

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: const CustomAppBar(title: 'Forgot Password', showBackButton: true),

      body: Stack(

        children: [

          // decorative triangle bottom-right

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

          SafeArea(

            child: SingleChildScrollView(

              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 28.0),

              child: Column(

                children: [

                  // Card container similar to your design screenshot

                  Container(

                    width: double.infinity,

                    decoration: BoxDecoration(

                      color: AppColors.cardBackground,

                      borderRadius: BorderRadius.circular(20),

                    ),

                    padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),

                    child: Column(

                      children: [

                        const SizedBox(height: 6),

                        const Text(

                          'Enter your email and we\'ll send\nyou a password reset link',

                          textAlign: TextAlign.center,

                          style: TextStyle(

                            fontSize: 16,

                            color: Colors.grey,

                            height: 1.4,

                          ),

                        ),

                        const SizedBox(height: 24),

                        // Email input

                        Form(

                          key: _formKey,

                          child: Column(

                            children: [

                              CustomTextField(

                                label: 'Email',

                                controller: _emailController,

                                keyboardType: TextInputType.emailAddress,

                                validator: _validateEmail,

                                prefixIcon: const Icon(Icons.email_outlined, color: AppColors.textHint, size: 20),

                              ),

                              const SizedBox(height: 20),

                              // Send Reset Link button — pill shaped like the screenshot

                              SizedBox(

                                width: double.infinity,

                                child: CustomButton(

                                  text: 'Send Reset Link',

                                  isLoading: _isSending,

                                  backgroundColor: AppColors.primaryBlue,

                                  onPressed: _isSending ? null : _sendResetLink,

                                ),

                              ),

                              const SizedBox(height: 18),

                              const Divider(height: 1),

                              const SizedBox(height: 12),

                            ],

                          ),

                        ),

                      ],

                    ),

                  ),

                  const SizedBox(height: 28),

                ],

              ),

            ),

          ),

        ],

      ),

    );

  }

}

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