import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatTextFieldRow extends StatelessWidget {
  const ChatTextFieldRow(
      {Key? key, required this.focusnode, required this.controller})
      : super(key: key);
  final FocusNode focusnode;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Material(
      elevation: 1,
      color: Colors.white,
      child: SizedBox(
        // height: size.height*0.1,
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
                  onSubmitted: (vlaue) {
                    focusnode.unfocus();
                  },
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
      ),
    );
  }
}
