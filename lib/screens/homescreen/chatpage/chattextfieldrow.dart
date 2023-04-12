import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/message.dart';
import 'package:talk/services/camera.dart';
import 'package:talk/services/firestore.dart';
import 'package:random_string/random_string.dart';

class ChatTextFieldRow extends StatelessWidget {
  const ChatTextFieldRow(
      {Key? key,
      required this.focusnode,
      required this.controller,
      required this.currentuserid,
      required this.chatuserid})
      : super(key: key);
  final FocusNode focusnode;
  final TextEditingController controller;
  final String currentuserid;
  final String chatuserid;

  Future _sendmessage(BuildContext context) async {
    if (controller.text.trim().isNotEmpty) {
      focusnode.unfocus();
      String id = randomString(15);
      await Firestore().sendmessage(
        message: Message(
          id: id,
          text: controller.text,
          senderid: currentuserid,
          fileurl: null,
          isimage: false,
          isvideo: false,
          datetime: Timestamp.now(),
        ),
        currentuserid: currentuserid,
        chatuserid: chatuserid,
        context: context,
      );
    }
    controller.clear();
  }

  Future sendfile({
    required BuildContext context,
    required bool isimage,
    required bool isvideo,
  }) async {
    String id = randomString(15);
    await Camera().putchatfile(
      context: context,
      currentuserid: currentuserid,
      chatuserid: chatuserid,
      message: Message(
        id: id,
        text: null,
        senderid: currentuserid,
        isimage: isimage,
        isvideo: isvideo,
        datetime: Timestamp.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Material(
      elevation: 1,
      color: Colors.white,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: size.width * 0.03,
                top: size.height * 0.01,
                bottom: size.height * 0.02,
              ),
              child: TextField(
                focusNode: focusnode,
                controller: controller,
                onSubmitted: (vlaue) async => await _sendmessage(context),
                cursorColor: Colors.green,
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  fillColor: Colors.grey,
                  focusColor: Colors.green,
                  hintStyle: GoogleFonts.merriweather(color: Colors.black),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                        color: Colors.green, style: BorderStyle.solid),
                  ),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () async {
              await sendfile(
                context: context,
                isimage: true,
                isvideo: false,
              );
            },
            icon: Icon(
              Platform.isAndroid ? Icons.photo : CupertinoIcons.photo,
              size: size.width * 0.06,
              color: Colors.green,
            ),
          ),
          IconButton(
            onPressed: () async {
              await sendfile(
                context: context,
                isimage: false,
                isvideo: true,
              );
            },
            icon: Icon(
              Platform.isAndroid
                  ? Icons.video_camera_front_outlined
                  : CupertinoIcons.video_camera_solid,
              size: size.width * 0.06,
              color: Colors.green,
            ),
          ),
          IconButton(
            onPressed: () => _sendmessage(context),
            icon: Icon(
              Platform.isAndroid
                  ? Icons.send
                  : CupertinoIcons.arrowshape_turn_up_right_circle_fill,
              size: size.width * 0.06,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
