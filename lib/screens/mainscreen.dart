import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/homescreen.dart';
import 'package:talk/screens/loginscreen/loginscreen.dart';
import 'package:talk/services/firestore.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<User?>(context);
    if (user == null) {
      return LoginScreen();
    } else {
      return StreamProvider<Users?>.value(
        value: Firestore(streamuserid: user.uid).userdata,
        initialData: null,
        child:  HomeScreen(userid: user.uid),
      );
    }
  }
}
