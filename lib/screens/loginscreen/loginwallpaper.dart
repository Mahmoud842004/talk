import 'package:flutter/material.dart';

class LoginWallpaper extends StatelessWidget {
  const LoginWallpaper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.1,
      child: Image.asset(
        'assets/loginwallpaper.jpg',
        fit: BoxFit.cover,
      ),
    );
  }
}
