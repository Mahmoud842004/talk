import 'package:flutter/material.dart';

void showimage({
  required BuildContext context,
  required String? imageurl,
  required Size size,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        iconPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        buttonPadding: EdgeInsets.zero,
        actionsPadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        content: Container(
          height: size.height * 0.3,
          width: size.width * 0.3,
          decoration: BoxDecoration(
            image: imageurl==null?const DecorationImage(
              image: AssetImage('assets/user.png'),
              fit: BoxFit.fill,
            ):DecorationImage(
              image: NetworkImage(imageurl),
              fit: BoxFit.fill,
            ),
          ),
        ),
      );
    },
  );
}
