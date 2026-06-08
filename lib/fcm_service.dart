import 'dart:convert';
import 'package:http/http.dart' as http;

class FCMService {
  static Future<void> sendBookingNotification({
    required String token,
    required String kosName,
    required String userName,
  }) async {
    const String serverKey = "ISI_SERVER_KEY_FIREBASE_KAMU";

    await http.post(
      Uri.parse("https://fcm.googleapis.com/fcm/send"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "key=$serverKey",
      },
      body: jsonEncode({
        "to": token,
        "notification": {
          "title": "Booking Kos Baru 🔥",
          "body": "$userName booking kos $kosName",
          "sound": "default"
        },
        "priority": "high",
        "data": {
          "type": "booking",
        }
      }),
    );
  }
}