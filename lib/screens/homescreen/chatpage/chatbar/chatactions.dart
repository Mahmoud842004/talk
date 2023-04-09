import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatActions extends StatelessWidget {
  const ChatActions({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return PopupMenuButton(
      constraints: BoxConstraints(minWidth: size.width * 0.5),
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            child: ListTile(
              leading: Icon(
                Platform.isAndroid ? Icons.phone : CupertinoIcons.phone,
                color: Colors.white,
              ),
              title: Text(
                'Call',
                style: GoogleFonts.merriweather(color: Colors.white),
              ),
            ),
          ),
          PopupMenuItem(
            child: ListTile(
              leading: Icon(
                Platform.isAndroid
                    ? Icons.video_call
                    : CupertinoIcons.video_camera,
                color: Colors.white,
              ),
              title: Text(
                'Vidio call',
                style: GoogleFonts.merriweather(color: Colors.white),
              ),
            ),
          ),
          PopupMenuItem(
            child: ListTile(
              leading: Icon(
                Platform.isAndroid ? Icons.delete : CupertinoIcons.delete,
                color: Colors.white,
              ),
              title: Text(
                'Delete chat history',
                style: GoogleFonts.merriweather(color: Colors.white),
              ),
            ),
          ),
        ];
      },
      color: Colors.green,
      child: Padding(
        padding: EdgeInsets.only(right: size.width * 0.03),
        child: Icon(
          Platform.isAndroid ? Icons.menu : CupertinoIcons.list_bullet,
          color: Colors.green,
        ),
      ),
    );
  }
}
