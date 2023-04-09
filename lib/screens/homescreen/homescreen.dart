import 'package:flutter/material.dart';
import 'package:talk/screens/homescreen/theappbar.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: const [
            TheAppBar(),
          ],
        ),
      ),
    );
  }
}
