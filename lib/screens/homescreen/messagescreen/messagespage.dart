
import 'package:flutter/material.dart';
import 'package:talk/screens/homescreen/messagescreen/searchbar.dart';
import 'package:talk/services/adaptive%20and%20responsive/maintext.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      color: Colors.white,
      width: size.width,
      height: size.height,
      padding: EdgeInsets.only(
        left: size.width * 0.05,
        top: size.height * 0.05,
        right: size.width * 0.05,
      ),
      child: Column(
        children: [
          MainText(text: 'Messages', size: size),
          const SearchBar(),
        ],
      ),
    );
  }
}
