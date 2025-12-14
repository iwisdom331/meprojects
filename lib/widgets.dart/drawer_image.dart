import 'package:flutter/material.dart';

class DrawerImage extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;
  const DrawerImage(
      {super.key,
      required this.imagePath,
      required this.onTap,
      required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 21,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
        ),
        child: Image.asset(
          imagePath,
          width: 38,
          height: 21,
        ),
      ),
    );
  }
}
