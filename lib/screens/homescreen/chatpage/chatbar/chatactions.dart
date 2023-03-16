import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatActions extends StatelessWidget {
  const ChatActions({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // TODO:adding video calls and voice calls
        IconButton(
          onPressed: () {},
          icon: Icon(
            Platform.isAndroid ? Icons.video_call : CupertinoIcons.video_camera,
            color: Colors.green,
          ),
        ),

        IconButton(
          onPressed: () {},
          icon: Icon(
            Platform.isAndroid ? Icons.call : CupertinoIcons.phone,
            color: Colors.green,
          ),
        )
      ],
    );
  }
}
