import 'dart:async';
import 'package:flutter/material.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'onboarding.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // 🔥 INIT FCM
    initFCM();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => OnBoarding(),
          ),
        );
      },
    );
  }

  // ==============================
  // INIT FCM (TOKEN + TOPIC)
  // ==============================
  Future<void> initFCM() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      // 🔔 minta izin notif
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // 🔥 subscribe topic (INI PENTING UNTUK "KOS BARU")
      await messaging.subscribeToTopic("kos_baru");

      // 🔥 ambil token
      String? token = await messaging.getToken();

      User? user = FirebaseAuth.instance.currentUser;

      if (token != null && user != null) {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .set({
          "fcm_token": token,
        }, SetOptions(merge: true));

        print("🔥 FCM Token tersimpan: $token");
        print("📢 Subscribe topic kos_baru sukses");
      } else {
        print("⚠️ User belum login atau token null");
      }

    } catch (e) {
      print("❌ FCM init error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [

            Icon(
              Icons.house,
              size: 100,
              color: Colors.white,
            ),

            SizedBox(height: 20),

            Text(
              "TemanKos",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}