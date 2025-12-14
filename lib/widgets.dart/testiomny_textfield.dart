import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trademore_app/widgets.dart/helper.dart';

class MyTextField extends StatefulWidget {
  final String hinttext;
  final TextInputType keyboardType;
  final TextCapitalization? textCapitalization;
  final void Function(String?)? onSubmitted;
  final TextAlign? textAlign;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  const MyTextField({
    super.key,
    required this.hinttext,
    required this.keyboardType,
    this.textCapitalization,
    this.onSubmitted,
    this.textAlign,
    this.controller,
    this.onChanged,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            width: 0.3, color: Colors.white, style: BorderStyle.none),
      ),
      width: Helper.getWidth(357, context),
      height: 60,
      child: Row(
        children: [
          Image.asset('assets/image/testi_Icon.png'),
          SizedBox(width: Helper.getWidth(5, context)),
          TextField(
            textAlignVertical: TextAlignVertical.bottom,
            keyboardType: widget.keyboardType,
            cursorColor: const Color(0xffED3237),
            controller: widget.controller,
            onChanged: widget.onChanged,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: Colors.black,
            ),
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xffED3237),
              ),
              hintText: widget.hinttext,
              hintStyle: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: const Color(0xffCBCBCB),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
