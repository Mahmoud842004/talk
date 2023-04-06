import 'package:flutter/material.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView(
      {Key? key, required this.focusnode, required this.controller})
      : super(key: key);
  final FocusNode focusnode;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.white,
        child: GestureDetector(
          onTap: () {
            focusnode.unfocus();
          },
          child: ListView(
          ),
        ),
      ),
    );
  }
}
