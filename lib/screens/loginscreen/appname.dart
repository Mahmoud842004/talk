import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppName extends StatelessWidget {
  const AppName({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Positioned(
      left: size.width * 0.1,
      right: size.width * 0.1,
      top: size.height * 0.1,
      child: Row(
        children: [
          Text(
            'T',
            style:
                GoogleFonts.merriweather(fontSize: 80, color: Colors.green),
          ),
          AnimatedTextKit(
            animatedTexts: [
              TyperAnimatedText(
                'alk',
                speed: const Duration(
                  milliseconds: 300,
                ),
                textStyle: GoogleFonts.merriweather(
                  fontSize: 80,
                  color: Colors.green,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
