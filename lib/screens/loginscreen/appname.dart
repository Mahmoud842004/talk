import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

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
          const Text(
            'T',
            style: TextStyle(
              color: Colors.green,
              fontSize: 80,
            ),
          ),
          AnimatedTextKit(
            animatedTexts: [
              TyperAnimatedText(
                'alk',
                speed: const Duration(
                  milliseconds: 300,
                ),
                textStyle: const TextStyle(
                  fontSize: 80,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
