import 'package:cloud_firestore/cloud_firestore.dart';

class Firestore {
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  Future adduser({
    required String phonenumber,
    required String id,
  }) async {
    await users.doc(id).set(
      {
        'userid': id,
        'phonenumber': phonenumber,
      },
      SetOptions(merge: true),
    );
  }
}
