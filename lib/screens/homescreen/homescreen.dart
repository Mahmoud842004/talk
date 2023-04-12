import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/chatslistview.dart';
import 'package:talk/screens/homescreen/theappbar.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String userid = Provider.of<User>(context).uid;
    // TODO: make the user online and offline when open or leave the app
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children:  [
            const TheAppBar(),
            ChatsListView(userid: userid),
          ],
        ),
      ),
    );
  }
}
