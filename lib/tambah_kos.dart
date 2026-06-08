import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

class TambahKos extends StatefulWidget {
  const TambahKos({super.key});

  @override
  State<TambahKos> createState() => _TambahKosState();
}

class _TambahKosState extends State<TambahKos> {
  final TextEditingController nama = TextEditingController();
  final TextEditingController harga = TextEditingController();
  final TextEditingController lokasi = TextEditingController();
  final TextEditingController deskripsi = TextEditingController();
  final TextEditingController foto = TextEditingController();

  bool loading = false;

  // ==============================
  // FIREBASE NOTIF (FCM)
  // ==============================
  Future sendNotifKosBaru(String namaKos) async {
    const serverKey = "ISI_SERVER_KEY_KAMU";

    await http.post(
      Uri.parse("https://fcm.googleapis.com/fcm/send"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "key=$serverKey",
      },
      body: jsonEncode({
        "to": "/topics/kos_baru",
        "notification": {
          "title": "🏠 Kos Baru Tersedia",
          "body": "$namaKos sudah ditambahkan!",
        },
      }),
    );
  }

  // ==============================
  // TAMBAH KOS
  // ==============================
  Future<void> tambahKos() async {
    if (nama.text.isEmpty ||
        harga.text.isEmpty ||
        lokasi.text.isEmpty ||
        deskripsi.text.isEmpty ||
        foto.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua data wajib diisi")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      User? user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance.collection("kos").add({
        "nama_kos": nama.text.trim(),
        "harga": harga.text.trim(),
        "lokasi": lokasi.text.trim(),
        "deskripsi": deskripsi.text.trim(),
        "foto": foto.text.trim(),
        "uid": user?.uid,
        "email": user?.email,
        "created_at": FieldValue.serverTimestamp(),
      });

      // 🔥 KIRIM NOTIF FCM
      await sendNotifKosBaru(nama.text);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kos berhasil ditambahkan 🚀")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => loading = false);
  }

  // ==============================
  // UI INPUT FIELD
  // ==============================
  Widget inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text("Tambah Kos"),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const SizedBox(height: 10),

              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tambah Kos Baru",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Isi data kos dengan lengkap",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              inputField(
                controller: nama,
                label: "Nama Kos",
                icon: Icons.home,
              ),

              inputField(
                controller: harga,
                label: "Harga per bulan",
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
              ),

              inputField(
                controller: lokasi,
                label: "Lokasi",
                icon: Icons.location_on,
              ),

              inputField(
                controller: foto,
                label: "Link Gambar",
                icon: Icons.image,
              ),

              inputField(
                controller: deskripsi,
                label: "Deskripsi",
                icon: Icons.description,
                maxLines: 3,
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: loading ? null : tambahKos,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Simpan Kos",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}