import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/users.dart';

class SettingsAppBar extends StatelessWidget {
  const SettingsAppBar({Key? key, required this.userdata}) : super(key: key);

  final Users? userdata;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          color: Colors.green,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        userdata == null
            ? LoadingAnimationWidget.waveDots(
                color: Colors.green,
                size: 25,
              )
            : Text(
                '@${userdata!.name}',
                style:
                    GoogleFonts.merriweather(color: Colors.green, fontSize: 25),
              ),
      ],
    );
  }
}
