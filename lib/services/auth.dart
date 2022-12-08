import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:talk/screens/loginscreen/otpdialog.dart';

class AppAuth {
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream<User?> get userstream {
    return auth.userChanges();
  }

  Future signinwithphone(String phonenumber, BuildContext context) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phonenumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await auth.signInWithCredential(credential);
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
            );
          },
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  Future logout() async {
    await auth.signOut();
  }
}
