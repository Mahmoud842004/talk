import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/adaptive%20and%20responsive/showimage.dart';

class ChatCircularAvatar extends StatelessWidget {
  const ChatCircularAvatar({Key? key, this.data}) : super(key: key);

  final Users? data;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () {
        showimage(
          context: context,
          imageurl: data!.photourl.toString(),
          size: size,
        );
      },
      child: CircleAvatar(
        radius: 28,
        backgroundColor: data!.photourl == null ? Colors.grey : null,
        backgroundImage:
            data!.photourl == null ? null : NetworkImage(data!.photourl!),
        child: data!.photourl == null
            ? Icon(
                Platform.isAndroid ? Icons.person : CupertinoIcons.person,
                color: Colors.black,
              )
            : null,
      ),
    );
  }
}
