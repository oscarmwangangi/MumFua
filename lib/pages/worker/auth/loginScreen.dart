import 'package:flutter/material.dart';
import 'package:mam_fua/pages/worker/auth/auth_helpers.dart';
import 'package:mam_fua/pages/worker/data/model/user.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';
import 'registerScreen.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;

  static const String id = 'login_screen';

  const LoginScreen({
    required this.authRepository,
    super.key,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool _otpSent = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final phone = AuthUtils.formatPhone(_phoneController.text.trim());

      if (!_otpSent) {
        final sent = await widget.authRepository.sendOtp(phone);

        if (!mounted) return;

        if (sent) {
          setState(() => _otpSent = true);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('OTP sent successfully')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Phone number not registered')),
          );
        }
      } else {
        final User? user = await widget.authRepository.verifyOtp(
          phone: phone,
          otp: _otpController.text.trim(),
        );

        if (!mounted) return;

        if (user == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid OTP')),
          );
        } else {
          AuthUtils.navigateToUserDashboard(context, user.role);
        }
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: AuthBrandHeader(),
                  ),

                  const SizedBox(height: 35),

                  Text(
                    _otpSent ? 'Verify your phone' : 'Welcome back',
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    _otpSent
                        ? 'Enter the OTP sent to your phone number.'
                        : 'Enter your phone number to continue.',
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Phone Number',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    enabled: !_otpSent,
                    decoration: authInputDecoration(
                      hint: '07XX XXX XXX',
                      icon: Icons.phone_outlined,
                    ),
                    validator: AuthUtils.validatePhone,
                  ),

                  if (_otpSent) ...[
                    const SizedBox(height: 20),

                    const Text(
                      'One-Time Password (OTP)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      decoration: authInputDecoration(
                        hint: 'Enter 6-digit OTP',
                        icon: Icons.lock_outline,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the OTP';
                        }

                        if (value.trim().length != 6) {
                          return 'OTP must contain 6 digits';
                        }

                        return null;
                      },
                    ),
                  ],

                  const SizedBox(height: 25),

                  AuthPrimaryButton(
                    text: _otpSent ? 'Verify OTP' : 'Send OTP',
                    onPressed: _login,
                    isLoading: _isLoading,
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RegisterScreen.id);
                      },
                      child: const Text(
                        "Don't have an account? Register",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
