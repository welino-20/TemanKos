// ==============================
// EDIT_KOS.DART
// EDIT DATA KOS
// ==============================

import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class EditKos extends StatefulWidget {

  final String id;

  final Map<String, dynamic> kos;

  EditKos({

    required this.id,

    required this.kos,
  });

  @override
  State<EditKos> createState() =>
  _EditKosState();
}

class _EditKosState
extends State<EditKos> {

  // CONTROLLER
  late TextEditingController nama;

  late TextEditingController harga;

  late TextEditingController lokasi;

  late TextEditingController foto;

  late TextEditingController deskripsi;

  bool loading = false;

  @override
  void initState() {

    super.initState();

    // AMBIL DATA LAMA
    nama =
    TextEditingController(

      text:
      widget.kos['nama_kos'],
    );

    harga =
    TextEditingController(

      text:
      widget.kos['harga'],
    );

    lokasi =
    TextEditingController(

      text:
      widget.kos['lokasi'],
    );

    foto =
    TextEditingController(

      text:
      widget.kos['foto'],
    );

    deskripsi =
    TextEditingController(

      text:
      widget.kos['deskripsi'],
    );
  }

  // ==========================
  // UPDATE DATA
  // ==========================
  Future updateData() async {

    setState(() {
      loading = true;
    });

    try {

      await FirebaseFirestore.instance

      .collection("kos")

      .doc(widget.id)

      .update({

        "nama_kos":
        nama.text,

        "harga":
        harga.text,

        "lokasi":
        lokasi.text,

        "foto":
        foto.text,

        "deskripsi":
        deskripsi.text,
      });

      ScaffoldMessenger.of(context)

      .showSnackBar(

        SnackBar(

          content: Text(
            "Data berhasil diupdate",
          ),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context)

      .showSnackBar(

        SnackBar(

          content: Text(
            "Gagal update data",
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.grey[200],

      appBar: AppBar(

        title: Text(
          "Edit Kos",
        ),

        backgroundColor:
        Color(0xFF1565C0),

        foregroundColor:
        Colors.white,
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: ListView(

          children: [

            // NAMA
            TextField(

              controller: nama,

              decoration: InputDecoration(

                labelText:
                "Nama Kos",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 15),

            // HARGA
            TextField(

              controller: harga,

              decoration: InputDecoration(

                labelText:
                "Harga",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 15),

            // LOKASI
            TextField(

              controller: lokasi,

              decoration: InputDecoration(

                labelText:
                "Lokasi",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 15),

            // FOTO
            TextField(

              controller: foto,

              decoration: InputDecoration(

                labelText:
                "Link Foto",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 15),

            // DESKRIPSI
            TextField(

              controller:
              deskripsi,

              maxLines: 4,

              decoration: InputDecoration(

                labelText:
                "Deskripsi",

                filled: true,

                fillColor:
                Colors.white,

                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 30),

            // BUTTON UPDATE
            SizedBox(

              height: 55,

              child: ElevatedButton(

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Color(0xFF1565C0),
                ),

                onPressed:

                loading
                ? null
                : () {

                    updateData();
                  },

                child:

                loading

                ? CircularProgressIndicator(
                    color: Colors.white,
                  )

                : Text(

                    "Update",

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