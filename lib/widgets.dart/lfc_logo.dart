import 'package:flutter/material.dart';
import 'package:trademore_app/widgets.dart/helper.dart';

class LfcLogo extends StatefulWidget {
  final String imagePath;
  final VoidCallback onTap;
  const LfcLogo({super.key, required this.imagePath, required this.onTap});

  @override
  State<LfcLogo> createState() => _LfcLogoState();
}

class _LfcLogoState extends State<LfcLogo> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        height: Helper.getHeight(45, context),
        width: Helper.getWidth(117, context),
        child: Image.asset(
          widget.imagePath,
          height: 41,
          width: 117,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
