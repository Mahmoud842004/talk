import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/chatpage.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    Key? key,
    required this.size,
    required this.element,
  }) : super(key: key);

  final Size size;
  final Users element;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            Navigator.of(context).pushReplacement(
              Platform.isAndroid
                  ? MaterialPageRoute(
                      builder: (context) {
                        return const ChatPage();
                      },
                    )
                  : CupertinoPageRoute(
                      builder: (context) {
                        return const ChatPage();
                      },
                    ),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(size.width * 0.03),
            child: Text(
              element.name,
              style: GoogleFonts.merriweather(
                color: Colors.black,
                fontSize: 15,
              ),
            ),
          ),
        ),
        Divider(
          color: Colors.grey,
          thickness: 1,
          endIndent: size.width * 0.03,
          indent: size.width * 0.03,
        ),
      ],
    );
  }
}
