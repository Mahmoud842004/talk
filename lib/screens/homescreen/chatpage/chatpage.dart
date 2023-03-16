import 'package:flutter/material.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatuserlisttile.dart';
import 'package:talk/screens/homescreen/chatpage/chattextfieldrow.dart';
import 'package:talk/screens/homescreen/chatpage/messageslistview.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';

class ChatPage extends StatelessWidget {
  const ChatPage(
      {super.key, required this.currentuserid, required this.chatuserid});
  final String currentuserid;
  final String chatuserid;
  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ChatUserListTile(chatuserid: chatuserid),
            const MessagesListView(),
            const ChatTextFieldRow()
          ],
        ),
      ),
    );
  }
}
