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
    // TODO:adding push notification from cloud functions
    // TODO:adding the app logo and splash screen
    // TODO:testing app all type of testing and try it on iphone 
    // TODO:talking pictures of the app to put it in my portfolio
    var user = Provider.of<User?>(context);
    if (user == null) { 
      return LoginScreen();
    } else {
      return StreamProvider<Users?>.value(
        value: Firestore(streamuserid: user.uid).userdata,
        initialData: null,
        child:  HomeScreen(user:user),
      );
    }
  }
}
