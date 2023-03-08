import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/firestore.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var userslist = await Firestore().getusers(context);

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

class CustomSearchdelegate extends SearchDelegate {
  final List<Users> userslist;

  CustomSearchdelegate({required this.userslist});
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      color: Colors.green,
      icon: Icon(Icons.adaptive.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return ListView();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var userprovider = Provider.of<User?>(context);
    Size size = MediaQuery.of(context).size;
    List<Widget> widgetslist = [];
    for (Users element in userslist) {
      if (element.name.toLowerCase().contains(query.toLowerCase()) &&
          element.id != userprovider!.uid) {
        widgetslist.add(
          InkWell(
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
        );
      }
    }
    return Container(
      color: Colors.white,
      child: ListView(
        children: widgetslist,
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) => null;
}
