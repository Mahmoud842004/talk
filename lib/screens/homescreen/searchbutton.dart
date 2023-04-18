// ignore_for_file: library_private_types_in_public_api

import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/searchpage/searchdelegate.dart';
import 'package:talk/services/firestore.dart';

class SearchButton extends StatefulWidget {
  const SearchButton({Key? key}) : super(key: key);

  @override
  _SearchButtonState createState() => _SearchButtonState();
}

class _SearchButtonState extends State<SearchButton> {
  bool searching = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: searching
          ? InkWell(
              onTap: () {
                setState(() {
                  searching == false;
                });
              },
              child: LoadingAnimationWidget.threeRotatingDots(
                color: Colors.green,
                size: 20,
              ),
            )
          : IconButton(
              onPressed: () async {
                late List<Users> userslist;
                setState(
                  () {
                    searching = true;
                  },
                );
                userslist = await Firestore().getusers(context);

                if (userslist.isNotEmpty) {
                  // ignore: use_build_context_synchronously
                  showSearch(
                    context: context,
                    delegate: CustomSearchdelegate(userslist: userslist),
                  );
                }
                setState(() {
                  searching = false;
                });
              },
              icon: Icon(
                Platform.isAndroid ? Icons.search : CupertinoIcons.add,
                color: Colors.green,
              ),
            ),
    );
  }
}
