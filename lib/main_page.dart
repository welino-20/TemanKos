// ==============================
// MAIN_PAGE.DART
// BOTTOM NAVIGATION
// ==============================

import 'package:flutter/material.dart';

import 'home.dart';

import 'cari.dart';

import 'profile.dart';

class MainPage extends StatefulWidget {

  final String username;

  MainPage({

    required this.username,
  });

  @override
  State<MainPage> createState() =>
      _MainPageState();
}

class _MainPageState
    extends State<MainPage> {

  // INDEX NAVBAR
  int selectedIndex = 0;

  // LIST PAGE
  late List pages;

  @override
  void initState() {

    super.initState();

    pages = [

      Home(
        username: widget.username,
      ),

      Cari(),

      Profile(),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[selectedIndex],

      // ======================
      // BOTTOM NAVIGATION
      // ======================
      bottomNavigationBar:

      BottomNavigationBar(

        currentIndex:
            selectedIndex,

        onTap: (index) {

          setState(() {

            selectedIndex =
                index;
          });
        },

        selectedItemColor:
            Color(0xFF1565C0),

        items: [

          BottomNavigationBarItem(

            icon: Icon(
              Icons.home,
            ),

            label: "Beranda",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.search,
            ),

            label: "Cari",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.person,
            ),

            label: "Profile",
          ),
        ],
      ),
    );
  }
}