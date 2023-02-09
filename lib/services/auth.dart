import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:talk/screens/loginscreen/otpdialog.dart';
import 'package:talk/services/adaptive and responsive/error.dart';
import 'package:talk/services/firestore.dart';

class AppAuth {
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream<User?> get userstream {
    return auth.userChanges();
  }

  Future signinwithphone(String phonenumber, BuildContext context) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phonenumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        var usercredential = await auth.signInWithCredential(credential);
        await Firestore().adduser(
          phonenumber: phonenumber,
          id: usercredential.user!.uid,
        );
      },
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.message.toString(),
              style: const TextStyle(color: Colors.green),
            ),
          ),
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        showBottomSheet(
          context: context,
          builder: (context) {
            return OtpDialog(
              verificationId: verificationId,
              phonenumber: phonenumber,
            );
          },
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  Future logout({required BuildContext context}) async {
    try {
      await auth.signOut();
    } catch (e) {
      showerror(errormessage: e.toString(), context: context);
    }
  }
}
