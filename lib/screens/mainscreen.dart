import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen.dart';
import 'package:talk/screens/loginscreen/loginscreen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<User?>(context);
    print('main screen');
    if (user == null) {
      return LoginScreen();
    } else {
      return const HomeScreen();
    }
  }
}
