import 'package:flutter/material.dart';

class SocialsButton extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;
  const SocialsButton({
    super.key,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48.88,
        height: 48.88,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xffEAEAF5),
            width: 1.0,
          ),
        ),
        child: Center(
          child: Image.asset(
            imagePath,
            width: 24.0,
            height: 24.0,
          ),
        ),
      ),
    );
  }
}
