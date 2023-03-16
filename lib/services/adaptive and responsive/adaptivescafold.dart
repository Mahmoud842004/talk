import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdaptiveScafold extends StatelessWidget {
  final Widget child;
  final Color? color;
  final Widget? navigationbar;
  const AdaptiveScafold(
      {super.key, required this.child, this.color, this.navigationbar});

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return Scaffold(
        body: child,
        backgroundColor: color,
        resizeToAvoidBottomInset: true,

      );
    } else {
      return CupertinoPageScaffold(
        backgroundColor: color,
        resizeToAvoidBottomInset: true,
        child: child,
      );
    }
  }
}
