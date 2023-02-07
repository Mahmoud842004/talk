import 'package:flutter/material.dart';
import 'package:talk/services/adaptive/adaptivescafold.dart';
import 'package:talk/services/auth.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return AdaptiveScafold(
      child: Container(
        alignment: Alignment.center,
        color: Colors.white,
        height: height,
        width: width,
        child: GestureDetector(
          onTap: () async {
            await AppAuth().logout(context: context);
          },
          child: const Text(
            'home screen',
          ),
        ),
      ),
    );
  }
}
