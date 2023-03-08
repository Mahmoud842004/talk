import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainText extends StatelessWidget {
  const MainText({Key? key, required this.text, required this.size}) : super(key: key);
  final String text;
  final Size size;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: size.height*0.05),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          text,
          style: GoogleFonts.merriweather(color: Colors.black, fontSize: 40),
        ),
      ),
    );
  }
}
