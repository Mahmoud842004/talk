import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talk/models/message.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/firestore.dart';

class Camera {
  Future putuserimage({
    required Users userprovider,
    required ImageSource imagesource,
    required BuildContext context,
  }) async {
    var file = await ImagePicker().pickImage(
      source: imagesource,
      maxHeight: 480,
      maxWidth: 640,
      imageQuality: 50,
    );
    if (file != null) {
      await FirebaseStorage.instance
          .ref()
          .child('users')
          .child(userprovider.id)
          .putFile(
            File(file.path),
          );
      var photourl = await FirebaseStorage.instance
          .ref()
          .child('users')
          .child(userprovider.id)
          .getDownloadURL();
      await Firestore().userimage(
        userid: userprovider.id,
        photourl: photourl,
      );
    }
  }

  Future putchatfile({
    required BuildContext context,
    required Message message,
    required String currentuserid,
    required String chatuserid,
  }) async {
    XFile? file;
    if (message.isvideo) {
      // TODO:fix video size error
      file = await ImagePicker().pickVideo(
          source: ImageSource.gallery,
          maxDuration: const Duration(seconds: 10));
    } else {
      file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxHeight: 480,
        maxWidth: 640,
        imageQuality: 50,
      );
    }
    if (file != null) {
      await FirebaseStorage.instance
          .ref()
          .child('chats')
          .child(message.id)
          .putFile(
            File(file.path),
          );
      var photourl = await FirebaseStorage.instance
          .ref()
          .child('chats')
          .child(message.id)
          .getDownloadURL();
      message.fileurl = photourl;
      // ignore: use_build_context_synchronously
      await Firestore().sendmessage(
        message: message,
        currentuserid: currentuserid,
        chatuserid: chatuserid,
        context: context,
      );
    }
  }
}
