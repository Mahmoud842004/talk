import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/chat.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/chatpage/chatpage.dart';
import 'package:talk/services/adaptive%20and%20responsive/navigate.dart';
import 'package:talk/services/firestore.dart';

class ChatWidget extends StatefulWidget {
  const ChatWidget({Key? key, required this.chat, required this.userid, required this.size})
      : super(key: key);
  final Chat chat;
  final String userid;
  final Size size;
  @override
  // ignore: library_private_types_in_public_api
  _ChatWidgetState createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  late StreamSubscription sub;
  Users? chatuser;

  @override
  void initState() {
    super.initState();
    sub = Firestore(streamuserid: widget.chat.userchatid).userdata.listen(
      (event) {
        setState(() {
          chatuser = event;
        });
      },
    );
  }

  Widget subtilewidget() {
    if (widget.chat.useridlastmessage == widget.userid) {
      if (widget.chat.islastimage) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Me :',
              style: GoogleFonts.merriweather(
                color: Colors.grey,
                fontSize: 18,
              ),
            ),
            Icon(
              Platform.isAndroid ? Icons.image : CupertinoIcons.photo,
              color: Colors.grey,
              size: 18,
            ),
          ],
        );
      } else if (widget.chat.islastvideo) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Me :',
              style: GoogleFonts.merriweather(
                color: Colors.grey,
                fontSize: 18,
              ),
            ),
            Icon(
              Platform.isAndroid
                  ? Icons.video_camera_back_outlined
                  : CupertinoIcons.video_camera,
              color: Colors.grey,
              size: 18,
            ),
          ],
        );
      } else {
        return Text(
          'Me : ${widget.chat.lastmessage}',
          style: GoogleFonts.merriweather(
            color: Colors.grey,
            fontSize: 18,
          ),
        );
      }
    } else {
      if (widget.chat.islastimage) {
        return Icon(
          Platform.isAndroid ? Icons.image : CupertinoIcons.photo,
          color: Colors.green,
          size: 18,
        );
      } else if (widget.chat.islastvideo) {
        return Icon(
          Platform.isAndroid
              ? Icons.video_camera_back_outlined
              : CupertinoIcons.video_camera,
          color: Colors.green,
          size: 18,
        );
      } else {
        return Text(
          widget.chat.lastmessage.toString(),
          style: GoogleFonts.merriweather(
            color: Colors.green,
            fontSize: 18,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.size.width * 0.02,
        vertical: widget.size.height * 0.02,
      ),
      child: chatuser == null
          ? Container()
          : InkWell(
              onTap: (() => navigate(
                    context: context,
                    screen: ChatPage(
                      currentuserid: widget.userid,
                      chatuserid: chatuser!.id,
                    ),
                  )),
              child: ListTile(
                subtitle: subtilewidget(),
                title: Text(
                  chatuser!.name.toString(),
                  style: GoogleFonts.merriweather(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
                leading: Container(
                  width: widget.size.width * 0.18,
                  height: widget.size.height * 0.1,
                  decoration: BoxDecoration(
                    image: chatuser!.photourl != null
                        ? DecorationImage(
                            image: NetworkImage(
                              chatuser!.photourl.toString(),
                            ),
                            fit: BoxFit.fill,
                          )
                        : const DecorationImage(
                            image: AssetImage('assets/user.png'),
                          ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
    );
  }
}
