// ignore_for_file: library_private_types_in_public_api

import 'dart:io';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/screens/homescreen/callspage/callspage.dart';
import 'package:talk/screens/homescreen/searchbutton.dart';
import 'package:talk/screens/homescreen/settingspage/settingspage.dart';

import '../../services/adaptive and responsive/navigate.dart';

class TheAppBar extends StatefulWidget {
  const TheAppBar({Key? key}) : super(key: key);

  @override
  _TheAppBarState createState() => _TheAppBarState();
}

class _TheAppBarState extends State<TheAppBar> {
  bool showmenu = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedTextKit(
            totalRepeatCount: 1,
            animatedTexts: [
              TypewriterAnimatedText(
                'Talk',
                speed: const Duration(milliseconds: 500),
                textStyle:
                    GoogleFonts.merriweather(color: Colors.green, fontSize: 40),
              ),
            ],
          ),
          const Expanded(child: SizedBox()),
          AnimatedOpacity(
            opacity: showmenu ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Builder(builder: (context) {
              var size = MediaQuery.of(context).size;
              return Container(
                width: size.width * 0.3,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        navigate(
                          context: context,
                          screen: const CallPage(),
                        );
                      },
                      icon: Icon(
                        Platform.isAndroid ? Icons.call : CupertinoIcons.phone,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (showmenu) {
                          navigate(
                            context: context,
                            screen: const SettingsPage(),
                          );
                        }
                      },
                      icon: Icon(
                        Platform.isAndroid
                            ? Icons.person
                            : CupertinoIcons.person,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                if (showmenu == false) {
                  showmenu = true;
                } else {
                  showmenu = false;
                }
              });
            },
            icon: Icon(Platform.isAndroid ? Icons.pages : CupertinoIcons.add),
            color: Colors.green,
          ),
          const SearchButton(),
        ],
      ),
    );
  }
}
