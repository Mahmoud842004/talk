import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/firestore.dart';

import 'adaptive and responsive/error.dart';

class Camera {
  Future putimage({
    required Users userprovider,
    required ImageSource imagesource,
    required BuildContext context,
  }) async {
    var file = await ImagePicker().pickImage(
      source: imagesource,
      imageQuality: 50,
    );
    var connectivity = Connectivity().checkConnectivity();
    if (file != null) {
      // ignore: unrelated_type_equality_checks
      if (connectivity == ConnectivityResult.wifi ||
          // ignore: unrelated_type_equality_checks
          connectivity == ConnectivityResult.mobile) {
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
      } else {
        showerror(
          errormessage: 'There is no internet conneciton',
          context: context,
        );
      }
    }
  }
}
