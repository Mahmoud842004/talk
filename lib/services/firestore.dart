import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:talk/models/users.dart';

import 'adaptive and responsive/error.dart';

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
        'name': 'Here your name is putted',
        'caption': 'Hello,I love talking',
        'showisonline': true,
        'isonline': true,
      },
      SetOptions(merge: true),
    );
  }

  Stream<Users?> get userdata {
    return users.doc(streamuserid).snapshots().map(
          (event) => Users.fromMap(map: event.data(), id: event.id),
        );
  }

  Future userimage({required String userid, required String? photourl}) async {
    await users.doc(userid).set(
      {'photourl': photourl},
      SetOptions(
        merge: true,
      ),
    );
  }

  Future deleteimage(
      {required String userproviderid, required BuildContext context}) async {
    try {
      await Firestore().userimage(
        userid: userproviderid,
        photourl: null,
      );
      await FirebaseStorage.instance
          .ref()
          .child('users')
          .child(userproviderid)
          .delete();
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }
}
