import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/message.dart';
import 'package:talk/screens/homescreen/chatpage/imageorvideo.dart';

class ChatMessage extends StatelessWidget {
  const ChatMessage({
    Key? key,
    required this.message,
    required this.currentuserid,
    required this.chatuserid,
  }) : super(key: key);
  final Message message;
  final String currentuserid;
  final String chatuserid;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    bool thisuser = message.senderid == currentuserid ? true : false;

    EdgeInsets margin = EdgeInsets.symmetric(
      horizontal: size.width * 0.05,
      vertical: size.height * 0.01,
    );

    EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: size.width * 0.1,
      vertical: size.height * 0.03,
    );

    BoxDecoration decoration = BoxDecoration(
      color: thisuser ? Colors.green : Colors.grey,
      borderRadius: BorderRadius.only(
        bottomLeft: const Radius.circular(30),
        bottomRight: const Radius.circular(30),
        topLeft:
            thisuser ? const Radius.circular(30) : const Radius.circular(0),
        topRight:
            thisuser ? const Radius.circular(0) : const Radius.circular(30),
      ),
    );

    return Row(
      mainAxisAlignment:
          thisuser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        message.isimage || message.isvideo
            ? ImageOrVideo(
                size: size,
                message: message,
                thisuser: thisuser,
              )
            : Container(
                margin: margin,
                padding: padding,
                decoration: decoration,
                child: Text(
                  message.text!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.merriweather(
                    color: Colors.black,
                  ),
                ),
              ),
      ],
    );
  }
}
