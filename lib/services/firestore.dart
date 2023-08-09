import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:talk/models/chat.dart';
import 'package:talk/models/message.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/messaging.dart';

import 'adaptive and responsive/error.dart';

class Firestore {
  CollectionReference users = FirebaseFirestore.instance.collection('users');
  String? streamuserid;
  String? streamuserid2;
  Firestore({this.streamuserid, this.streamuserid2});

  Future<Users> getuser(String userid) async {
    var userdoc = await users.doc(userid).get();
    return Users.fromMap(map: userdoc.data(), id: userid);
  }

  Future adduser({
    required String phonenumber,
    required String id,
  }) async {
    String? token = await Messaging().gettoken();
    await users.doc(id).set(
      {
        'phonenumber': phonenumber,
        'showisonline': true,
        'isonline': true,
        'token': token,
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

  Future updatename(
      {required BuildContext context,
      required String name,
      required String userid}) async {
    try {
      await users.doc(userid).set(
        {'name': name},
        SetOptions(
          merge: true,
        ),
      );
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }

  Future updatecaption(
      {required BuildContext context,
      required String caption,
      required String userid}) async {
    try {
      await users.doc(userid).set(
        {'caption': caption},
        SetOptions(
          merge: true,
        ),
      );
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }

  Future updateshowisonline(
      {required BuildContext context,
      required bool showisonline,
      required String userid}) async {
    try {
      await users.doc(userid).set(
        {'showisonline': showisonline},
        SetOptions(
          merge: true,
        ),
      );
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }

  Future updateisonline(
      {required BuildContext context,
      required bool isonline,
      required String userid}) async {
    try {
      await users.doc(userid).set(
        {'isonline': isonline},
        SetOptions(
          merge: true,
        ),
      );
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }

  Future getusers(BuildContext context) async {
    try {
      List<Users> userslist = [];
      QuerySnapshot documents = await users.get();
      for (var element in documents.docs) {
        userslist.add(Users.fromMap(map: element.data(), id: element.id));
      }
      return userslist;
    } catch (e) {
      showerror(
        errormessage: e.toString(),
        context: context,
      );
    }
  }

  Stream<List<Message>> get chatmessagesstream {
    return users
        .doc(streamuserid)
        .collection('chats')
        .doc(streamuserid2)
        .collection('messages')
        .snapshots()
        .map(
      (event) {
        List<Message> messageslist = [];
        for (var element in event.docs) {
          messageslist
              .add(Message.fromMap(map: element.data(), id: element.id));
        }
        return messageslist;
      },
    );
  }

  Future sendmessage({
    required Message message,
    required String currentuserid,
    required String chatuserid,
    required BuildContext context,
  }) async {
    try {
      await users
          .doc(currentuserid)
          .collection('chats')
          .doc(chatuserid)
          .collection('messages')
          .doc(message.id)
          .set(
        {
          'text': message.text,
          'senderid': message.senderid,
          'datetime': message.datetime,
          'isvideo': message.isvideo,
          'isimage': message.isimage,
          'fileurl': message.fileurl,
        },
        SetOptions(merge: true),
      );
      await users.doc(currentuserid).collection('chats').doc(chatuserid).set(
        {
          'lastmessage': message.text,
          'islastvideo': message.isvideo,
          'islastimage': message.isimage,
          'useridlastmessage': currentuserid,
          'datetime': message.datetime,
        },
        SetOptions(merge: true),
      );
      await users
          .doc(chatuserid)
          .collection('chats')
          .doc(currentuserid)
          .collection('messages')
          .doc(message.id)
          .set(
        {
          'text': message.text,
          'senderid': message.senderid,
          'datetime': message.datetime,
          'isvideo': message.isvideo,
          'isimage': message.isimage,
          'fileurl': message.fileurl,
        },
        SetOptions(merge: true),
      );
      await users.doc(chatuserid).collection('chats').doc(currentuserid).set(
        {
          'lastmessage': message.text,
          'islastvideo': message.isvideo,
          'islastimage': message.isimage,
          'useridlastmessage': currentuserid,
          'datetime': message.datetime,
        },
        SetOptions(merge: true),
      );

      await Messaging().sendnotification(chatuserid: chatuserid, message: message); 
    } catch (e) {
      showerror(errormessage: e.toString(), context: context);
    }
  }

  Stream<List<Chat>> get chatsstream {
    return users.doc(streamuserid).collection('chats').snapshots().map((event) {
      List<Chat> chatslist = [];
      for (var chat in event.docs) {
        chatslist.add(
          Chat.fromMap(map: chat.data(), id: chat.id),
        );
      }
      return chatslist;
    });
  }
}
