import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/services/adaptive and responsive/error.dart';
import 'package:talk/services/firestore.dart';

class OtpDialog extends StatefulWidget {
  final String verificationId;
  final String phonenumber;
  const OtpDialog({
    super.key,
    required this.verificationId,
    required this.phonenumber,
  });

  @override
  // ignore: library_private_types_in_public_api
  _OtpDialogState createState() => _OtpDialogState();
}

class _OtpDialogState extends State<OtpDialog> {
  bool _onEditing = true;
  String? _code;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Material(
      child: Container(
        height: height * 0.2,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            VerificationCode(
              textStyle: const TextStyle(fontSize: 20.0, color: Colors.black),
              keyboardType: TextInputType.number,
              underlineColor: Colors.green,
              length: 6,
              cursorColor: Colors.green,
              clearAll: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'clear all',
                  style: GoogleFonts.merriweather(
                    fontSize: 15,
                    color: Colors.green,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              onCompleted: (value) => onCompleted(
                value: value,
                phonenumber: widget.phonenumber,
                context: context,
                verificationId: widget.verificationId,
              ),
              onEditing: (bool value) {
                setState(() {
                  _onEditing = value;
                });
                if (!_onEditing) FocusScope.of(context).unfocus();
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: _onEditing
                    ? const Text('Please enter full code')
                    : Text('Your code: $_code'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void onCompleted({
  required String value,
  required String phonenumber,
  required BuildContext context,
  required String verificationId,
}) async {
  final FirebaseAuth auth = FirebaseAuth.instance;
  var newphonenumber = phonenumber;
  try {
    var connectivity = Connectivity().checkConnectivity();
    // ignore: unrelated_type_equality_checks
    if (connectivity == ConnectivityResult.wifi ||
        // ignore: unrelated_type_equality_checks
        connectivity == ConnectivityResult.mobile) {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: value,
      );
      Navigator.pop(context);
      auth.signInWithCredential(credential).then(
        (usercredential) {
          Firestore().adduser(
            phonenumber: newphonenumber,
            id: usercredential.user!.uid,
          );
        },
      );
    } else {
      showerror(
        errormessage: 'There is no internet conneciton',
        context: context,
      );
    }
  } catch (e) {
    showerror(
      errormessage: e.toString(),
      context: context,
    );
  }
}
