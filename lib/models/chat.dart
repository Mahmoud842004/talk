import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String userchatid;
  final String? lastmessage;
  final String useridlastmessage;
  final bool islastvideo;
  final bool islastimage;
  final Timestamp datetime;

  factory Chat.fromMap({required map, required String id}) {
    return Chat(
      userchatid: id,
      lastmessage: map!['lastmessage'],
      useridlastmessage: map['useridlastmessage'],
      islastvideo: map['islastvideo'],
      islastimage: map['islastimage'],
      datetime: map['datetime'],
    );
  }

  const Chat({
    required this.userchatid,
    required this.lastmessage,
    required this.useridlastmessage,
    required this.islastimage,
    required this.islastvideo,
    required this.datetime,
  });
}
