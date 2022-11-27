import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class LoginImage extends StatelessWidget {
  const LoginImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(
        top: size.height * 0.1,
        left: size.width * 0.1,
      ),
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
                  milliseconds: 500,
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
