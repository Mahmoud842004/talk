import 'dart:async';
import 'package:flutter/material.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatactions.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatcircularavatar.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatname.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/leadingarrow.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/loadingchatlisttile.dart';
import 'package:talk/services/firestore.dart';

class ChatUserListTile extends StatefulWidget {
  const ChatUserListTile(
      {Key? key, required this.chatuserid, required this.currentuserid})
      : super(key: key);

  final String chatuserid;
  final String currentuserid;

  @override
  State<ChatUserListTile> createState() => _ChatUserListTileState();
}

class _ChatUserListTileState extends State<ChatUserListTile> {
  late StreamSubscription _sub;
  Users? userdata;

  @override
  void initState() {
    _sub = Firestore(streamuserid: widget.chatuserid).userdata.listen((event) {
      setState(() {
        userdata = event;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (userdata == null) {
      return const LoadingChatListTile();
    } else {
      return Material(
        elevation: 1,
        color: Colors.white,
        child: ListTile(
          contentPadding: const EdgeInsets.only(top: 10),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChatCircularAvatar(data: userdata),
              Builder(builder: (context) {
                var size = MediaQuery.of(context).size;
                return SizedBox(width: size.width * 0.05);
              }),
              ChatName(data: userdata),
            ],
          ),
          leading: const LeadingArrow(),
          trailing: ChatActions(
            currentuserid: widget.currentuserid,
            chatuserid: widget.chatuserid,
          ),
        ),
      );
    }
  }
}
