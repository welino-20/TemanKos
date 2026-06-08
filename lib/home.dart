// ==============================
// HOME.DART
// MARKETPLACE VERSION MODERN
// TANPA ROLE SYSTEM
// ==============================

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'detail_kos.dart';

class Home extends StatefulWidget {
  final String username;

  const Home({
    super.key,
    required this.username,
  });

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // ==========================
  // GET DATA FIRESTORE
  // ==========================
  Stream<QuerySnapshot> getData() {
    return FirebaseFirestore.instance
        .collection("kos")
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      // ======================
      // APP BAR
      // ======================
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        elevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              "TemanKos",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            Text(
              "Halo, ${widget.username}",
              style: const TextStyle(
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),

      // ======================
      // BODY
      // ======================
      body: StreamBuilder<QuerySnapshot>(
        stream: getData(),
        builder: (context, snapshot) {
          // LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ERROR
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Terjadi Error",
              ),
            );
          }

          final data = snapshot.data!.docs;

          // DATA KOSONG
          if (data.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada data kos",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            );
          }

          return ListView.builder(
            padding:
                const EdgeInsets.only(
              top: 10,
              bottom: 20,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              var kos = data[index];

              Map<String, dynamic> kosData =
                  kos.data()
                      as Map<String, dynamic>;

              return Container(
                margin:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black12,
                      blurRadius: 10,
                      offset:
                          const Offset(0, 4),
                    ),
                  ],
                ),
                child: InkWell(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailKos(
                          kosData,
                        ),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      // ======================
                      // FOTO
                      // ======================
                      ClipRRect(
                        borderRadius:
                            const BorderRadius
                                .vertical(
                          top: Radius.circular(
                            20,
                          ),
                        ),
                        child: Image.network(
                          kosData['foto'] ??
                              "",
                          height: 200,
                          width:
                              double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return Container(
                              height: 200,
                              color: Colors
                                  .grey[300],
                              child:
                                  const Center(
                                child: Icon(
                                  Icons.image,
                                  size: 60,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Padding(
                        padding:
                            const EdgeInsets
                                .all(15),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            // ======================
                            // BADGE
                            // ======================
                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal:
                                    10,
                                vertical:
                                    5,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: Colors
                                    .green
                                    .shade100,
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  20,
                                ),
                              ),
                              child:
                                  const Text(
                                "Tersedia",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .green,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                  fontSize:
                                      12,
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 12,
                            ),

                            // ======================
                            // NAMA KOS
                            // ======================
                            Text(
                              kosData[
                                      'nama_kos'] ??
                                  "",
                              style:
                                  const TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            // ======================
                            // LOKASI
                            // ======================
                            Row(
                              children: [
                                const Icon(
                                  Icons
                                      .location_on,
                                  color:
                                      Colors
                                          .red,
                                  size: 20,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                  child: Text(
                                    kosData[
                                            'lokasi'] ??
                                        "",
                                    style:
                                        TextStyle(
                                      color: Colors
                                              .grey[
                                          700],
                                      fontSize:
                                          14,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                              height: 12,
                            ),

                            Divider(
                              color:
                                  Colors.grey
                                      .shade300,
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            // ======================
                            // HARGA
                            // ======================
                            Text(
                              kosData[
                                      'harga'] ??
                                  "",
                              style:
                                  const TextStyle(
                                color: Colors
                                    .green,
                                fontSize: 22,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                              height: 4,
                            ),

                            const Text(
                              "per bulan",
                              style:
                                  TextStyle(
                                color: Colors
                                    .grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}