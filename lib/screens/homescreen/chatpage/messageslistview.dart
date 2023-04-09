import 'dart:async';

import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/message.dart';
import 'package:talk/services/firestore.dart';

class MessagesListView extends StatefulWidget {
  const MessagesListView(
      {Key? key,
      required this.focusnode,
      required this.controller,
      required this.currentuserid,
      required this.chatuserid})
      : super(key: key);
  final FocusNode focusnode;
  final TextEditingController controller;
  final String currentuserid;
  final String chatuserid;

  @override
  State<MessagesListView> createState() => _MessagesListViewState();
}

class _MessagesListViewState extends State<MessagesListView> {
  late StreamSubscription _sub;
  List<Message>? messageslist;
  @override
  void initState() {
    _sub = Firestore(
      streamuserid: widget.currentuserid,
      streamuserid2: widget.chatuserid,
    ).chatmessagesstream.listen((event) {
      setState(
        () {
          messageslist = event;
        },
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.white,
        child: GestureDetector(
          onTap: () {
            widget.focusnode.unfocus();
          },
          child: messageslist == null
              ? Center(
                  child: LoadingAnimationWidget.threeRotatingDots(
                      color: Colors.green, size: 30),
                )
              : messageslist!.isEmpty
                  ? null
                  : ListView.builder(
                    reverse: true,
                      itemBuilder: (context, index) {
                        return Text(
                          messageslist![index].text,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                          ),
                        );
                      },
                      itemCount:messageslist!.length ,
                    ),
        ),
      ),
    );
  }
}
