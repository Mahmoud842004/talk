import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:talk/screens/mainscreen.dart';

void main() {
  ErrorWidget.builder = (details) {
    return Material(
      child: Container(
        color: Colors.white,
        child: Center(
          child: Text(details.exception.toString()),
        ),
      ),
    );
  };
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return const MaterialApp(
        home: MainScreen(),
      );
    } else {
      return const CupertinoApp(
        home: MainScreen(),
      );
    }
  }
}
