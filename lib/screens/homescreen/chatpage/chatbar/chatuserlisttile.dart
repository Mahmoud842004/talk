import 'package:flutter/material.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatactions.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatcircularavatar.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/chatname.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/leadingarrow.dart';
import 'package:talk/screens/homescreen/chatpage/chatbar/loadingchatlisttile.dart';
import 'package:talk/services/adaptive%20and%20responsive/error.dart';
import 'package:talk/services/firestore.dart';

class ChatUserListTile extends StatelessWidget {
  const ChatUserListTile({Key? key, required this.chatuserid})
      : super(key: key);

  final String chatuserid;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingChatListTile();
        } else if (snapshot.hasError) {
          showerror(errormessage: snapshot.error.toString(), context: context);
          return const LoadingChatListTile();
        } else {
          return ListTile(
            contentPadding: const EdgeInsets.only(top: 10),
            title: Row(
              children: [
                ChatCircularAvatar(data: snapshot.data),
                Builder(builder: (context) {
                  var size = MediaQuery.of(context).size;
                  return SizedBox(width: size.width * 0.05);
                }),
                ChatName(data: snapshot.data),
              ],
            ),
            leading: const LeadingArrow(),
            trailing: const ChatActions(),
          );
        }
      },
      stream: Firestore(streamuserid: chatuserid).userdata,
    );
  }
}
