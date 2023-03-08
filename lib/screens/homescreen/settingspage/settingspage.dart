import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/adaptive%20and%20responsive/maintext.dart';
import 'package:talk/screens/homescreen/settingspage/updatedatatile.dart';
import 'package:talk/screens/homescreen/settingspage/userdatatile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var userprovider = Provider.of<Users?>(context);
    return SingleChildScrollView(
      child: Container(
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
            MainText(text: 'Settings', size: size),
            UserDataTile(userprovider: userprovider, size: size),
            SizedBox(height: size.height * 0.01),
            UpdateDataTile.name(userprovider: userprovider, size: size),
            SizedBox(height: size.height * 0.05),
            UpdateDataTile.caption(userprovider: userprovider, size: size),
            SizedBox(height: size.height * 0.05),
            UpdateDataTile.showisonline(userprovider: userprovider, size: size),
          ],
        ),
      ),
    );
  }
}
