import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:talk/models/message.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/firestore.dart';

class Messaging {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final String servertoken =
      'BLDkuggF_V0ERJviMpQyv-UkCUM8AfGiEjwr6QMync5zll-Uc4gnxnJ0dC6xMRamb7TSWgrModpK4A1BnY_LJcg';
  Future<String?> gettoken() async {
    String? token = await _firebaseMessaging.getToken();
    return token;
  }

  Future<void> init() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
  }

  Future<void> sendnotification(
      {required String chatuserid, required Message message}) async {
    Users user = await Firestore().getuser(message.senderid);
    String? token = user.token;
    String name = user.name!;
    await http.post(
      Uri.parse('https://fcm.googleapis.com/fcm/send'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'key=$servertoken',
      },
      body: jsonEncode(
        <String, dynamic>{
          'notification': <String, dynamic>{
            'body': message.text ?? 'A file is just sent to you',
            'title': name,
          },
          'priority': 'high',
          'data': <String, dynamic>{
            'click_action': 'FLUTTER_NOTIFICATION_CLICK',
            'id': '1',
            'status': 'done'
          },
          'to': token,
        },
      ),
    );
  }
}
