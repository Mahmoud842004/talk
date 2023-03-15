import 'package:flutter/material.dart';

class LoginWallpaper extends StatelessWidget {
  const LoginWallpaper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var size  = MediaQuery.of(context).size;
    return Opacity(
      opacity: 1,
      child: Image.asset(
        'assets/login backimage.png',
        fit: BoxFit.fill,
        width: size.width,
        height: size.height,
      ),
    );
  }
}
