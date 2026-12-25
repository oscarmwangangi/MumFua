
import 'package:flutter/material.dart';
import 'package:mam_fua/pages/worker/data/model/user.dart';
import 'package:mam_fua/pages/worker/data/repository/auth_repository.dart';

class RegisterScreen extends StatefulWidget {
  final AuthRepository authRepository;
  static const String id = 'register_screen';

  const RegisterScreen({
    super.key,
    required this.authRepository,
  });

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  UserRole _selectedRole = UserRole.customer;
  bool _isLoading = false;
  String? _errorMessage;

  String _formatPhone(String phone) {
    String value = phone.replaceAll(RegExp(r'\s+'), '');

    if (value.startsWith('+')) {
      value = value.substring(1);
    }

    if (value.startsWith('0')) {
      value = '254${value.substring(1)}';
    } else if (value.startsWith('7') || value.startsWith('1')) {
      value = '254$value';
    }

    return value;
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final phone = _formatPhone(_phoneController.text.trim());

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final user = await widget.authRepository.register(
        lastName: _lastNameController.text.trim(),
        firstName: _firstNameController.text.trim(),
        phone: phone,
        email: _emailController.text.trim(),
        role: _selectedRole,
      );

      if (!mounted) return;

      if (user == null) {
        setState(() {
          _errorMessage =
          'This phone number is already registered. Please log in.';
        });
        return;
      }

      // Navigate according to the registered user's role.
      switch (user.role) {
        case UserRole.customer:
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/customer',
                (route) => false,
          );
          break;

        case UserRole.worker:
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/worker',
                (route) => false,
          );
          break;

        case UserRole.admin:
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/admin',
                (route) => false,
          );
          break;
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Registration failed. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildRoleOption({
    required UserRole role,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _selectedRole == role;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedRole = role;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFE8F5EE)
                : Colors.white,
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF087443)
                  : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 30,
                color: isSelected
                    ? const Color(0xFF087443)
                    : Colors.grey,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
              if (isSelected)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Icon(
                    Icons.check_circle,
                    color: Color(0xFF087443),
                    size: 20,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFF087443),
          width: 2,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF087443);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text('Create Account'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.home_work_outlined,
                        size: 55,
                        color: primaryColor,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Mam Fua',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF064E36),
                        ),
                      ),
                      Text('Clean Clothes. Happy Home.'),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                const Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Get started in just a few steps.',
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 25),

                // Full name
                const Text(
                  'Full Name',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                TextFormField(
                  controller: _firstNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    hint: 'Enter your first name',
                    icon: Icons.person_outline,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter fist name';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _lastNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    hint: 'Enter your last name',
                    icon: Icons.person_outline,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your last name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Phone number
                const Text(
                  'Phone Number',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _inputDecoration(
                    hint: '07XX XXX XXX',
                    icon: Icons.phone_outlined,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }

                    final phone = _formatPhone(value.trim());

                    if (phone.length != 12 ||
                        !phone.startsWith('254')) {
                      return 'Enter a valid Kenyan phone number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Email
                const Text(
                  'Email',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _inputDecoration(
                    hint: 'example@email.com',
                    icon: Icons.email_outlined,
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty &&
                        !RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(value.trim())) {
                      return 'Enter a valid email address';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 25),

                const Text(
                  'Account Type',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    _buildRoleOption(
                      role: UserRole.customer,
                      title: 'Customer',
                      subtitle: 'Book services',
                      icon: Icons.person_outline,
                    ),

                    const SizedBox(width: 12),

                    _buildRoleOption(
                      role: UserRole.worker,
                      title: 'Worker',
                      subtitle: 'Offer services',
                      icon: Icons.cleaning_services_outlined,
                    ),
                  ],
                ),

                if (_errorMessage != null) ...[
                  const SizedBox(height: 15),
                  Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                        : const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        '/login',
                      );
                    },
                    child: const Text(
                      'Already have an account? Login',
                      style: TextStyle(color: primaryColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
