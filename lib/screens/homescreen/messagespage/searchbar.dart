import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/messagespage/searchdelegate.dart';
import 'package:talk/services/firestore.dart';
import 'package:talk/services/providers.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({Key? key}) : super(key: key);
  // TODO: update it to be loading search bar 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var userslist = await Firestore().getusers(context);
        // ignore: use_build_context_synchronously
        Provider.of<HideNavigationBar>(context,listen: false).change(true);
        showSearch(
          context: context,
          delegate: CustomSearchdelegate(
            userslist: userslist,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: const Color.fromRGBO(235, 235, 235, 1)),
        child: ListTile(
          leading:
              Icon(Platform.isAndroid ? Icons.search : CupertinoIcons.search),
          title: Text(
            'Search',
            style: GoogleFonts.merriweather(
                color: const Color.fromRGBO(158, 157, 162, 1), fontSize: 15),
          ),
        ),
      ),
    );
  }
}


