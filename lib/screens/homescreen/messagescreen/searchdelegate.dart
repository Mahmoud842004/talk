import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/messagescreen/searchwidget.dart';
import 'package:talk/services/providers.dart';
import '../../../models/users.dart';

class CustomSearchdelegate extends SearchDelegate {
  final List<Users> userslist;

  CustomSearchdelegate({required this.userslist});
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      color: Colors.green,
      icon: Icon(Icons.adaptive.arrow_back),
      onPressed: () {
        Provider.of<HideNavigationBar>(context,listen: false).change(false);
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    var userprovider = Provider.of<User?>(context);
    Size size = MediaQuery.of(context).size;
    List<Widget> widgetslist = [];
    for (Users element in userslist) {
      if (element.name.toLowerCase().contains(query.toLowerCase()) &&
          element.id != userprovider!.uid) {
        widgetslist.add(
          SearchWidget(size: size, element: element),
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
  Widget buildSuggestions(BuildContext context) {
    var userprovider = Provider.of<User?>(context);
    Size size = MediaQuery.of(context).size;
    List<Widget> widgetslist = [];
    for (Users element in userslist) {
      if (element.name.toLowerCase().contains(query.toLowerCase()) &&
          element.id != userprovider!.uid) {
        widgetslist.add(
          SearchWidget(size: size, element: element),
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
