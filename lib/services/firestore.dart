import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:talk/models/users.dart';

class Firestore {
  CollectionReference users = FirebaseFirestore.instance.collection('users');
  String? userid;
  Firestore({this.userid});

  Future adduser({
    required String phonenumber,
    required String id,
  }) async {
    await users.doc(id).set(
      {
        'userid': id,
        'phonenumber': phonenumber,
        'caption':'Hello,I love talking'
      },
      SetOptions(merge: true),
    );
  }

  Stream<Users?> get userdata {
    return users.doc(userid).snapshots().map(
          (event) => Users.fromMap(map: event.data(), id: event.id),
        );
  }
}
