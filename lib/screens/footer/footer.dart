import 'package:flutter/material.dart';
import 'package:food_delivery_app/common/common_extention.dart';
import 'package:food_delivery_app/screens/homePage.dart';
import 'package:food_delivery_app/screens/menu.dart';
import 'package:food_delivery_app/screens/more_page.dart';
import 'package:food_delivery_app/screens/offers_page.dart';
import 'package:food_delivery_app/screens/profile_screen.dart';

class footerPage extends StatefulWidget {
  const footerPage({super.key});

  @override
  State<footerPage> createState() => _footerPageState();
}

class _footerPageState extends State<footerPage> {
  int selected = 2;

  final pages = [
    MenuPage(),
    OffersPage(),
    HomePage(),
    ProfileScreen(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected],
      floatingActionButton: Container(
        width: 70.0,
        height: 70.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.orange, width: 3),
        ),
        child: FloatingActionButton(
          backgroundColor: selected == 2 ? Colors.orange : Colors.grey[300],
          shape: const CircleBorder(),

          onPressed: () {
            setState(() {
              selected = 2;
            });
          },

          child: const Icon(Icons.home, color: Colors.white, size: 30.0),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(blurRadius: 8, color: Color.fromARGB(255, 124, 124, 124)),
          ],
        ),

        child: BottomAppBar(
          color: Colors.white,
          shape: const CircularNotchedRectangle(),
          notchMargin: 15.0,

          child: SizedBox(
            height: 75,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                item(Icons.grid_view, "Menu", 0),

                item(Icons.local_offer, "Offer", 1),

                const SizedBox(width: 40),

                item(Icons.person, "Profile", 3),

                item(Icons.menu, "More", 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget item(IconData icon, String title, int index) {
    bool active = selected == index;

    return InkWell(
      onTap: () {
        setState(() {
          selected = index;
        });
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            color: active ? Colors.orange : TColor.primaryText,
            size: 30.0,
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: TextStyle(
              color: active ? Colors.orange : TColor.primaryText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
