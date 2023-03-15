import 'dart:io';
import 'package:country_codes/country_codes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/mainscreen.dart';
import 'package:talk/services/auth.dart';
import 'package:talk/services/providers.dart';

void main() async {

  // TODO: adding launch icon and splash screen
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await CountryCodes.init();
  ErrorWidget.builder = (details) {
    return Material(
      child: Container(
        color: Colors.white,
        child: Center(
          child: Text(details.exception.toString()),
        ),
      ),
    );
  };
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        StreamProvider<User?>.value(
          value: AppAuth().userstream,
          initialData: null,
        ),
        ChangeNotifierProvider<HideNavigationBar>.value(
          value: HideNavigationBar(),
        )
      ],
      child: Platform.isAndroid == true
          ? const MaterialApp(
              home: MainScreen(),
            )
          : const CupertinoApp(
              home: MainScreen(),
            ),
    );
  }
}
