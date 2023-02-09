import 'package:flutter/material.dart';
import 'package:talk/screens/loginscreen/appname.dart';
import 'package:talk/screens/loginscreen/loginbutton.dart';
import 'package:talk/screens/loginscreen/logintextfield.dart';
import 'package:talk/screens/loginscreen/loginwallpaper.dart';
import 'package:talk/services/adaptive and responsive/adaptivescafold.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
          child: SingleChildScrollView(
        child: Stack(
          children: [
            const LoginWallpaper(),
            const AppName(),
            LoginTextField(controller: controller),
            LoginButton(controller: controller),
          ],
        ),
      )),
    );
  }
}
