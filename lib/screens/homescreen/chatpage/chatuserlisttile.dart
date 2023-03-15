import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/chatpage/loadingchatlisttile.dart';
import 'package:talk/services/adaptive%20and%20responsive/error.dart';
import 'package:talk/services/firestore.dart';
import 'package:talk/services/providers.dart';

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
            contentPadding: EdgeInsets.zero,
            subtitle: snapshot.data!.showisonline
                ? Text(
                    snapshot.data!.isonline ? ' Online' : 'Offline',
                    style: GoogleFonts.merriweather(
                      color:
                          snapshot.data!.isonline ? Colors.green : Colors.black,
                    ),
                  )
                : null,
            title: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      snapshot.data!.photourl == null ? Colors.grey : null,
                  backgroundImage: snapshot.data!.photourl == null
                      ? null
                      : NetworkImage(snapshot.data!.photourl!),
                  child: snapshot.data!.photourl == null
                      ? Icon(
                          Platform.isAndroid
                              ? Icons.person
                              : CupertinoIcons.person,
                          color: Colors.black,
                        )
                      : null,
                ),
                Text(
                  snapshot.data!.name,
                  style: GoogleFonts.merriweather(
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            leading: IconButton(
              onPressed: () {
                Provider.of<HideNavigationBar>(context, listen: false)
                    .change(false);
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.adaptive.arrow_back,
                color: Colors.green,
              ),
            ),
          );
        }
      },
      stream: Firestore(streamuserid: chatuserid).userdata,
    );
  }
}


