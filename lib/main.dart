import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:talk/screens/mainscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
