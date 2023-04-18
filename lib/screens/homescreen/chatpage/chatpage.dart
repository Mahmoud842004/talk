import 'package:flutter/material.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatuserlisttile.dart';
import 'package:talk/screens/homescreen/chatpage/chattextfieldrow.dart';
import 'package:talk/screens/homescreen/chatpage/messageslistview.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';

class ChatPage extends StatefulWidget {
  const ChatPage(
      {super.key, required this.currentuserid, required this.chatuserid});
  final String currentuserid;
  final String chatuserid;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late FocusNode focusnode;

  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    focusnode = FocusNode();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    focusnode.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            ChatUserListTile(
              chatuserid: widget.chatuserid,
              currentuserid: widget.currentuserid,
            ),
            MessagesListView(
              focusnode: focusnode,
              controller: controller,
              currentuserid: widget.currentuserid,
              chatuserid: widget.chatuserid,
            ),
            ChatTextFieldRow(
              focusnode: focusnode,
              controller: controller,
              currentuserid: widget.currentuserid,
              chatuserid: widget.chatuserid,
            ),
          ],
        ),
      ),
    );
  }
}
