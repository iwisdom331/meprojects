import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trademore_app/widgets.dart/helper.dart';

class AuthTextFormField extends StatefulWidget {
  final String hintText;
  final bool isPassword;
  final TextInputType? keyboardType;
  final String? Function(String?) validator;
  final TextEditingController? controller;
  final void Function(String?)? onSaved;

  const AuthTextFormField({
    super.key,
    required this.hintText,
    this.isPassword = true,
    this.keyboardType,
    required this.validator,
    this.controller,
    this.onSaved,
  });

  @override
  State<AuthTextFormField> createState() => _AuthTextFormFieldState();
}

class _AuthTextFormFieldState extends State<AuthTextFormField> {
  late bool hidePassword;

  @override
  void initState() {
    hidePassword = widget.isPassword;
    super.initState();
  }

  void _toggleVisibility() {
    setState(() {
      hidePassword = !hidePassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Helper.getWidth(276, context),
      child: TextFormField(
        cursorColor: const Color(0xffED3237),
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          fontSize: 10,
        ),
        obscureText: hidePassword,
        validator: widget.validator,
        decoration: InputDecoration(
          suffixIconConstraints:
              const BoxConstraints(minWidth: 0, minHeight: 0),
          suffixIcon: widget.isPassword
              ? GestureDetector(
                  onTap: _toggleVisibility,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/image/eye_icon.png',
                        height: 5.95,
                        width: 10,
                      )
                    ],
                  ),
                )
              : null,
          isDense: true,
          contentPadding: const EdgeInsets.only(bottom: 4),
          hintText: widget.hintText,
          hintStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w400,
            color: const Color(0xffA8A7A7),
            fontSize: 10,
          ),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xffEAEAF5), width: 1.0),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xffEAEAF5), width: 1.0),
          ),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xffEAEAF5), width: 1.0),
          ),
        ),
      ),
    );
  }
}
