import 'package:flutter/material.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/loginwallpaper.jpg'),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
