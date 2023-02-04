import 'package:cloud_firestore/cloud_firestore.dart';

class Database {
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  Future adduser({required String phonenumber, required String userid}) async {
    await users.doc(userid).set({
      'phonenumber': phonenumber,
    }, SetOptions(merge: true));
  }
}
