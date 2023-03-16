import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatTextFieldRow extends StatelessWidget {
  const ChatTextFieldRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      height: size.height * 0.07,
      width: size.width,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            height: size.height * 0.06,
            width: size.width * 0.65,
            padding: EdgeInsets.only(
              left: size.width * 0.02,
              top: size.height * 0.01,
              bottom: size.height * 0.01,
            ),
            child: TextField(
              // TODO: fixing maxlines error
              maxLines: 2,
              decoration: InputDecoration(
                fillColor: Colors.grey,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Platform.isAndroid ? Icons.photo : CupertinoIcons.photo,
              size: size.width * 0.06,
              color: Colors.green,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Platform.isAndroid
                  ? Icons.video_camera_front_outlined
                  : CupertinoIcons.video_camera_solid,
              size: size.width * 0.06,
              color: Colors.green,
            ),
          ),
          IconButton(
            onPressed: () {},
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
