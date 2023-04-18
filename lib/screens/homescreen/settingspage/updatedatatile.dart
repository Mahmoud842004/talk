import 'dart:io';
import 'package:card_loading/card_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/firestore.dart';

class UpdateDataTile extends StatefulWidget {
  const UpdateDataTile.name({
    Key? key,
    this.updatetype = Updatetype.name,
    required this.userprovider,
    required this.size,
  }) : super(key: key);

  const UpdateDataTile.caption({
    Key? key,
    this.updatetype = Updatetype.caption,
    required this.userprovider,
    required this.size,
  }) : super(key: key);

  const UpdateDataTile.showisonline({
    Key? key,
    this.updatetype = Updatetype.showisonline,
    required this.userprovider,
    required this.size,
  }) : super(key: key);

  final Users? userprovider;
  final Updatetype updatetype;
  final Size size;

  @override
  State<UpdateDataTile> createState() => _UpdateDataTileState();
}

class _UpdateDataTileState extends State<UpdateDataTile> {
  TextEditingController? _controller;
  FocusNode? _focusNode;

  @override
  void initState() {
    _controller = TextEditingController();
    _focusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  Future<void> _updatedata(String newvalue) async {
    if (widget.updatetype == Updatetype.name) {
      await Firestore().updatename(
        context: context,
        name: newvalue,
        userid: widget.userprovider!.id,
      );
    } else {
      await Firestore().updatecaption(
        context: context,
        caption: newvalue,
        userid: widget.userprovider!.id,
      );
    }
  }

  String titletext() {
    if (widget.updatetype == Updatetype.name) {
      if (widget.userprovider!.name == null) {
        return 'your name';
      } else {
        return widget.userprovider!.name!;
      }
    } else if (widget.updatetype == Updatetype.caption) {
      if (widget.userprovider!.caption == null) {
        return 'your caption';
      } else {
        return widget.userprovider!.caption!;
      }
    } else {
      return 'show isonline';
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isandriod = Platform.isAndroid ? true : false;
    if (widget.userprovider == null) {
      return CardLoading(
        height: widget.size.height * 0.1,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        margin: EdgeInsets.only(
          bottom: widget.size.height * 0.02,
          top: widget.size.height * 0.02,
        ),
      );
    } else {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        minVerticalPadding: 0,
        title: widget.updatetype == Updatetype.showisonline
            ? Text(
                titletext(),
                style: GoogleFonts.merriweather(
                  color: Colors.black,
                ),
              )
            : TextField(
                controller: _controller,
                focusNode: _focusNode,
                decoration: InputDecoration(
                  hintText: widget.updatetype == Updatetype.name
                      ? 'Update your name'
                      : 'Update your caption',
                  hintStyle: GoogleFonts.merriweather(
                      fontSize: 15, color: Colors.black),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.green,
                    ),
                  ),
                ),
                onEditingComplete: () async {
                  await _updatedata(_controller!.text);
                  _controller!.clear();
                  _focusNode!.unfocus();
                },
              ),
        trailing: widget.updatetype == Updatetype.showisonline
            ? Switch.adaptive(
                value: widget.userprovider!.showisonline,
                onChanged: (value) async {
                  await Firestore().updateshowisonline(
                      context: context,
                      showisonline: value,
                      userid: widget.userprovider!.id);
                },
                focusColor: Colors.green,
                activeColor: Colors.green,
              )
            : IconButton(
                icon: Icon(isandriod ? Icons.keyboard : CupertinoIcons.pencil),
                onPressed: () {
                  _focusNode!.requestFocus();
                },
                color: Colors.green,
              ),
      );
    }
  }
}

enum Updatetype { name, caption, showisonline }
