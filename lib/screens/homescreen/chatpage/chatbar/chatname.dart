import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';

class ChatName extends StatelessWidget {
  const ChatName({
    Key? key, this.data,
  }) : super(key: key);

  final Users? data;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          data!.name,
          style: GoogleFonts.merriweather(
            color: Colors.black,
          ),
        ),
        data!.showisonline
            ? Text(
                data!.isonline ? ' Online' : 'Offline',
                textAlign: TextAlign.left,
                style: GoogleFonts.merriweather(
                  color: data!.isonline
                      ? Colors.green
                      : Colors.black,
                  fontSize: 15,
                ),
              )
            : const Text(''),
      ],
    );
  }
}
