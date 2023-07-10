import 'package:firebase_messaging/firebase_messaging.dart';

class Messaging {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String> gettoken() async {
    String token = _firebaseMessaging.getToken().toString();
    return token;
  }

  Future<void> init() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {});

    FirebaseMessaging.onBackgroundMessage(backgroundMessageHandler);

    // Request permission for handling foreground messages
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
  }

  Future<void> backgroundMessageHandler(RemoteMessage message) async {
    // Handle background message
  }
}
