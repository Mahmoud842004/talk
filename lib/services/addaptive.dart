import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

Widget adaptivescafold({@required child, Color? color}) {
  if (Platform.isAndroid) {
    return Scaffold(
      body: child,
      backgroundColor: color,
    );
  } else {
    return CupertinoPageScaffold(
      child: child,
      backgroundColor: color,
    );
  }
}
