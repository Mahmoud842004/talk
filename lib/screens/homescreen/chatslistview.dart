import 'dart:async';

import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/chat.dart';
import 'package:talk/screens/homescreen/chatwidget.dart';
import 'package:talk/services/firestore.dart';

class ChatsListView extends StatefulWidget {
  const ChatsListView({Key? key, required this.userid}) : super(key: key);
  final String userid;

  @override
  _ChatsListViewState createState() => _ChatsListViewState();
}

class _ChatsListViewState extends State<ChatsListView> {
  late StreamSubscription _sub;

  List<Chat>? chatslist;
  @override
  void initState() {
    super.initState();
    _sub = Firestore(streamuserid: widget.userid).chatsstream.listen((event) {
      event.sort(
        (a, b) {
          return a.datetime.toDate().compareTo(b.datetime.toDate());
        },
      );
      setState(() {
        chatslist = event;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    if (chatslist == null) {
      return Expanded(
        child: Center(
          child: LoadingAnimationWidget.threeRotatingDots(
              color: Colors.green, size: 25),
        ),
      );
    } else {
      return Expanded(
        child: ListView.separated(
          itemBuilder: (context, index) {
            var size = MediaQuery.of(context).size;
            return ChatWidget(
              chat: chatslist![index],
              userid: widget.userid,
              size: size,
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              indent: size.width * 0.04,
              endIndent: size.height * 0.04,
              color: Colors.grey,
              thickness: 0.5,
            );
          },
          itemCount: chatslist!.length,
        ),
      );
    }
  }
}
