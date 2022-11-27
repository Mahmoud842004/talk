import 'package:flutter/material.dart';
import 'package:talk/screens/loginscreen/loginimage.dart';
import 'package:talk/services/adaptive/adaptivescafold.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: const [
            LoginImage(),
          ],
        ),
      ),
    );
  }
}
