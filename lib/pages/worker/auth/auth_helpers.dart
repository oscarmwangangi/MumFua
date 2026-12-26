import 'package:flutter/material.dart';
import 'package:mam_fua/pages/worker/data/model/user.dart';
import 'package:mam_fua/pages/worker/screen/dashboardScreen.dart';

const Color kAuthPrimaryColor = Color(0xFF087443);

class AuthUtils {
  /// Formats phone numbers into standard Kenyan 254XXXXXXXXX format.
  static String formatPhone(String value) {
    String phone = value.replaceAll(RegExp(r'[\s+]'), '');

    if (phone.startsWith('+')) {
      phone = phone.substring(1);
    }

    if (phone.startsWith('0')) {
      phone = '254${phone.substring(1)}';
    } else if (phone.startsWith('7') || phone.startsWith('1')) {
      phone = '254$phone';
    }

    return phone;
  }

  /// Validates standard Kenyan phone numbers.
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }

    final phone = formatPhone(value.trim());

    if (phone.length != 12 || !phone.startsWith('254')) {
      return 'Enter a valid Kenyan phone number';
    }

    return null;
  }

  /// Navigates to the appropriate home screen based on [UserRole].
  static void navigateToUserDashboard(BuildContext context, UserRole role) {
    final routeName = switch (role) {
      UserRole.customer => '/customer',
      UserRole.worker => DashboardScreen.id,
      UserRole.admin => '/admin',
    };

    Navigator.pushNamedAndRemoveUntil(
      context,
      routeName,
      (route) => false,
    );
  }
}

/// Reusable input decoration for auth form text fields.
InputDecoration authInputDecoration({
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
      borderSide: const BorderSide(color: Colors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: kAuthPrimaryColor, width: 2),
    ),
  );
}

/// Shared header logo and branding widget for authentication screens.
class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.home_work_outlined,
          size: 55,
          color: kAuthPrimaryColor,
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
    );
  }
}

/// Shared full-width action button with loading indicator.
class AuthPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const AuthPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: kAuthPrimaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
                text,
                style: const TextStyle(fontSize: 17),
              ),
      ),
    );
  }
}
