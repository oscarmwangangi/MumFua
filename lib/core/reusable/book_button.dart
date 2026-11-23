import 'package:flutter/material.dart';
import 'package:mam_fua/core/constants.dart';

class BookButton extends StatelessWidget {

  final VoidCallback? onPressed;

  const BookButton({
    this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
        text: "Book Now",
        onPressed: onPressed ?? () {}
    );
  }
}