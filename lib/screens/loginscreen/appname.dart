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
      top: size.height * 0.05,
      child:Wrap(
        children: [
          Text(
            'H',
            style: GoogleFonts.merriweather(fontSize: 30, color: Colors.green),
          ),
          AnimatedTextKit(
            animatedTexts: [
              TyperAnimatedText(
                'ello, Guest !Welcome to Talk ',
                speed: const Duration(
                  milliseconds: 100,
                ),
                textStyle: GoogleFonts.merriweather(
                  fontSize: 30,
                  color: Colors.black,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}