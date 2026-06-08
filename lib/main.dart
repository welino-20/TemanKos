import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';

import 'splash_screen.dart';
import 'notification_service.dart';
import 'provider/kos_provider.dart';

// ==========================
// BACKGROUND HANDLER
// ==========================
Future<void> _firebaseMessagingBackgroundHandler(
    RemoteMessage message) async {
  await Firebase.initializeApp();

  debugPrint(
    "Background Message: ${message.notification?.title}",
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  // ==========================
  // INIT NOTIFICATION SERVICE
  // ==========================
  await NotificationService.init();

  // ==========================
  // BACKGROUND MESSAGE
  // ==========================
  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );

  // ==========================
  // REQUEST PERMISSION
  // ==========================
  FirebaseMessaging messaging =
      FirebaseMessaging.instance;

  NotificationSettings settings =
      await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  debugPrint(
    "Permission: ${settings.authorizationStatus}",
  );

  // ==========================
  // GET TOKEN
  // ==========================
  FirebaseMessaging.instance
      .getToken()
      .then((token) {
    debugPrint("FCM TOKEN:");
    debugPrint(token);
  });

  // ==========================
  // FOREGROUND NOTIFICATION
  // ==========================
  FirebaseMessaging.onMessage.listen(
    (RemoteMessage message) {
      debugPrint(
        "Title : ${message.notification?.title}",
      );

      debugPrint(
        "Body : ${message.notification?.body}",
      );
    },
  );

  // ==========================
  // NOTIFICATION CLICKED
  // ==========================
  FirebaseMessaging.onMessageOpenedApp.listen(
    (RemoteMessage message) {
      debugPrint(
        "Notification Clicked",
      );
    },
  );

  // ==========================
  // PROVIDER
  // ==========================
  runApp(
    ChangeNotifierProvider(
      create: (_) => KosProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      home: SplashScreen(),
    );
  }
}