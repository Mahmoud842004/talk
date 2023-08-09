import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/settingspage/Settingsappbar.dart';
import 'package:talk/screens/homescreen/settingspage/logoutbottom.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';
import 'package:talk/screens/homescreen/settingspage/updatedatatile.dart';
import 'package:talk/screens/homescreen/settingspage/userdatatile.dart';
import 'package:talk/services/firestore.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late StreamSubscription sub;
  Users? userdata;

  @override
  void initState() {
    final String userid = FirebaseAuth.instance.currentUser!.uid;
    sub = Firestore(streamuserid: userid).userdata.listen((event) {
      setState(() {
        userdata = event;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return AdaptiveScafold(
      color: Colors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.only(
                top: size.height * 0.02,
                left: size.width * 0.01,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SettingsAppBar(userdata: userdata),
                  SizedBox(height: size.height * 0.05),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.04),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UserDataTile(userprovider: userdata, size: size),
                        SizedBox(height: size.height * 0.05),
                        Text(
                          'Account',
                          style: GoogleFonts.merriweather(
                              color: Colors.black, fontSize: 20),
                        ),
                        SizedBox(height: size.height * 0.01),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: userdata == null
                              ? LoadingAnimationWidget.waveDots(
                                  color: Colors.black, size: 20)
                              : Text(
                                  userdata!.phonenumber,
                                  style: GoogleFonts.merriweather(
                                      color: Colors.black, fontSize: 20),
                                ),
                          subtitle: Text(
                            'Phone number',
                            style: GoogleFonts.merriweather(
                                color: Colors.grey, fontSize: 15),
                          ),
                        ),
                        SizedBox(height: size.height * 0.01),
                        UpdateDataTile.name(userprovider: userdata, size: size),
                        SizedBox(height: size.height * 0.05),
                        UpdateDataTile.caption(
                          userprovider: userdata,
                          size: size,
                        ),
                        SizedBox(height: size.height * 0.05),
                        UpdateDataTile.showisonline(
                          userprovider: userdata,
                          size: size,
                        ),
                        SizedBox(height: size.height * 0.05),
                        const Logoutbuttom(),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
