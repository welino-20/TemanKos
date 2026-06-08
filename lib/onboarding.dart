// ==============================
// ONBOARDING.DART
// ==============================

import 'package:flutter/material.dart';

import 'login.dart';

class OnBoarding extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.apartment,
              size: 150,
              color: Color(0xFF1565C0),
            ),

            SizedBox(height: 30),

            Text(

              "Cari Kos Jadi Lebih Mudah",

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(

              "Temukan kos nyaman dengan informasi lengkap dan foto menarik.",

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 40),

            SizedBox(

              width: double.infinity,
              height: 50,

              child: ElevatedButton(

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Color(0xFF1565C0),
                ),

                onPressed: () {

                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(
                      builder: (context)
                      => Login(),
                    ),
                  );
                },

                child: Text(

                  "Mulai",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}