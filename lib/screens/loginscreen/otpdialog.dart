import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';

class OtpDialog extends StatefulWidget {
  final String verificationId;
  const OtpDialog({super.key, required this.verificationId});

  @override
  // ignore: library_private_types_in_public_api
  _OtpDialogState createState() => _OtpDialogState();
}

class _OtpDialogState extends State<OtpDialog> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  bool _onEditing = true;
  String? _code;
  @override
  Widget build(BuildContext context) {
    print('fix issue after typing an wrong sms code');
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
              clearAll: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'clear all',
                  style: TextStyle(
                    fontSize: 14.0,
                    decoration: TextDecoration.underline,
                    color: Colors.green,
                  ),
                ),
              ),
              onCompleted: (String value) async {
                try {
                  PhoneAuthCredential credential = PhoneAuthProvider.credential(
                    verificationId: widget.verificationId,
                    smsCode: value,
                  );
                  Navigator.pop(context);
                  await auth.signInWithCredential(credential);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        e.toString(),
                        style: const TextStyle(color: Colors.green),
                      ),
                    ),
                  );
                }
              },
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
