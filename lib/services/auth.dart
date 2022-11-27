import 'package:firebase_auth/firebase_auth.dart';

class AppAuth {
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream get userstream {
    return auth.userChanges();
  }

  Future signinwithphone(String phonenumber) async {
    await auth.verifyPhoneNumber(
      phoneNumber: phonenumber,
      verificationCompleted: (c) {
        print('completed');
      },
      verificationFailed: (e) {},
      codeSent: (s, i) {
        print('code sent');
      },
      codeAutoRetrievalTimeout: (e) {
        print('code resent');
      },
    );
  }
}
