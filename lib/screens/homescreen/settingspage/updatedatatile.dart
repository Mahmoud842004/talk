import 'dart:io';

import 'package:card_loading/card_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';

class UpdateDataTile extends StatelessWidget {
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
  Widget build(BuildContext context) {
    bool isandriod = Platform.isAndroid ? true : false;
    if (userprovider == null) {
      return CardLoading(
        height: size.height * 0.1,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        margin: EdgeInsets.only(
          bottom: size.height * 0.02,
          top: size.height * 0.02,
        ),
      );
    } else {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        minVerticalPadding: 0,
        title: Text(
          updatetype == Updatetype.name
              ? userprovider!.name
              : updatetype == Updatetype.caption
                  ? userprovider!.caption
                  : 'Show isonline',
          style: GoogleFonts.merriweather(
            color: Colors.black,
          ),
        ),
        trailing: updatetype == Updatetype.showisonline
            ? Switch.adaptive(
                value: userprovider!.showisonline,
                onChanged: (value) {},
                focusColor: Colors.green,
              )
            : IconButton(
                icon: Icon(isandriod ? Icons.keyboard : CupertinoIcons.pencil),
                onPressed: () {},
                color: Colors.green,
              ),
      );
    }
  }
}

enum Updatetype { name, caption, showisonline }
