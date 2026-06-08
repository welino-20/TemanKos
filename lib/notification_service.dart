import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  static Future<void> init() async {
    FirebaseMessaging messaging =
        FirebaseMessaging.instance;

    await messaging.requestPermission();

    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) {
        print(
          "NOTIF MASUK: ${message.notification?.title}",
        );

        print(
          "ISI: ${message.notification?.body}",
        );
      },
    );
  }
}