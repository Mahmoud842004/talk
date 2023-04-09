import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
 final String userchatid;
 final String lastmessage;
 final String useridlastmessage;
 final bool islastvideo;
 final bool islastimage;
 final Timestamp datetime;

 const Chat({
    required this.userchatid,
    required this.lastmessage,
    required this.useridlastmessage,
    required this.islastimage,
    required this.islastvideo,
    required this.datetime,
  });
}
