import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';

class ChatName extends StatelessWidget {
  const ChatName({
    Key? key,
    this.data,
  }) : super(key: key);

  final Users? data;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Column(
      children: [
        Text(
          data!.name==null?'user name':data!.name!,
          style: GoogleFonts.merriweather(
            color: Colors.black,
          ),
        ),
        SizedBox(height: size.height * 0.008),
        data!.showisonline
            ? Text(
                data!.isonline ? ' Online' : 'Offline',
                textAlign: TextAlign.left,
                style: GoogleFonts.merriweather(
                  color: data!.isonline ? Colors.green : Colors.black,
                  fontSize: 15,
                ),
              )
            : const Text(''),
      ],
    );
  }
}
