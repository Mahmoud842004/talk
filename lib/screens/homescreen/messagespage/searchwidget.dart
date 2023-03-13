import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/chatpage/chatpage.dart';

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
    User? currentuser = Provider.of<User?>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            Navigator.of(context).pushReplacement(
              Platform.isAndroid
                  ? MaterialPageRoute(
                      builder: (context) {
                        return ChatPage(
                          chatuserid: element.id,
                          currentuserid: currentuser!.uid,
                        );
                      },
                    )
                  : CupertinoPageRoute(
                      builder: (context) {
                        return ChatPage(
                          chatuserid: element.id,
                          currentuserid: currentuser!.uid,
                        );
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
