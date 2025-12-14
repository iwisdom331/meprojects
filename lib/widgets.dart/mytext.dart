import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color? color;
  final FontStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final TextDecoration? textDecoration;

  const MyText({
    super.key,
    required this.text,
    required this.fontSize,
    this.color,
    this.style,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.fontWeight,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      textAlign: textAlign,
      overflow: overflow,
      style: GoogleFonts.poppins(
        fontWeight: fontWeight,
        decoration: textDecoration,
        color: color ?? Theme.of(context).textTheme.headlineMedium?.color,
        fontStyle: style,
        fontSize: fontSize,
      ),
    );
  }
}

class MyCustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color? color;
  final FontStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final TextDecoration? textDecoration;
  final double? height;
  final double? letterSpacing;
  final TextAlignVertical? textAlignVertical;

  const MyCustomText({
    super.key,
    required this.text,
    required this.fontSize,
    this.color,
    this.style,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.fontWeight,
    this.textDecoration,
    this.height,
    this.letterSpacing,
    this.textAlignVertical,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      textAlign: textAlign,
      overflow: overflow,
      style: GoogleFonts.roboto(
        letterSpacing: letterSpacing,
        height: height,
        fontWeight: fontWeight,
        decoration: textDecoration,
        color: color ?? Theme.of(context).textTheme.headlineMedium?.color,
        fontStyle: style,
        fontSize: fontSize,
      ),
    );
  }
}
