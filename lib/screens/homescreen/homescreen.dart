import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/chatslistview.dart';
import 'package:talk/screens/homescreen/theappbar.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';
import 'package:talk/services/firestore.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key, required this.user}) : super(key: key);
  final User user;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    Firestore().updateisonline(
      context: context,
      isonline: true,
      userid: widget.user.uid,
    );
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      Firestore().updateisonline(
        context: context,
        isonline: true,
        userid: widget.user.uid,
      );
    } else {
      Firestore().updateisonline(
        context: context,
        isonline: false,
        userid: widget.user.uid,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String userid = Provider.of<User>(context).uid;
    // TODO: make the user online and offline when open or leave the app
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const TheAppBar(),
            ChatsListView(userid: userid),
          ],
        ),
      ),
    );
  }
}
