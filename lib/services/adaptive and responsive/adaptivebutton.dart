import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Adaptivebutton extends StatelessWidget {
  const Adaptivebutton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.color,
  });
  final Widget child;
  final Function onPressed;
  final Color color;
  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return MaterialButton(
        onPressed: () {
          onPressed();
        },
        color: color,
        child: child,
      );
    } else {
      return CupertinoButton(
        onPressed: () {
          onPressed();
        },
        color: color,
        child: child,
      );
    }
  }
}
