
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:talk/models/users.dart';

class Firestore {
  CollectionReference users = FirebaseFirestore.instance.collection('users');
  String? streamuserid;
  Firestore({this.streamuserid});

  Future adduser({
    required String phonenumber,
    required String id,
  }) async {
    await users.doc(id).set(
      {
        'userid': id,
        'phonenumber': phonenumber,
        'caption': 'Hello,I love talking'
      },
      SetOptions(merge: true),
    );
  }

  Stream<Users?> get userdata {
    return users.doc(streamuserid).snapshots().map(
          (event) => Users.fromMap(map: event.data(), id: event.id),
        );
  }

  Future userimage({required String userid, required String photourl}) async {
   await users.doc(userid).set(
      {'photourl': photourl},
      SetOptions(
        merge: true,
      ),
    );
  }
}
