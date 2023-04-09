import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String id;
  final String text;
  final String senderid;
  final String? fileurl;
  final bool isimage;
  final bool isvideo;
  final Timestamp datetime;

  factory Message.fromMap({required map, required String id}) {
    return Message(
        id: id,
        text: map!['text'],
        senderid: map['senderid'],
        fileurl: map['fileurl'],
        isimage: map['isimage'],
        isvideo: map['isvideo'],
        datetime: map['datetime']);
  }

  Message({
    required this.id,
    required this.text,
    required this.senderid,
    required this.fileurl,
    required this.isimage,
    required this.isvideo,
    required this.datetime,
  });
}
