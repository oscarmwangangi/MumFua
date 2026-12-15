import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';

class BookButton extends StatelessWidget {

  final VoidCallback? onPressed;
  final String text;

  const BookButton({
    this.onPressed,
    required this.text,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
        text: text,
        onPressed: onPressed ?? () {}
    );
  }
}