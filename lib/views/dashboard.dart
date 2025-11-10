import 'package:flutter/material.dart';
import 'package:luminarapi/models/registration.dart';
import 'package:luminarapi/views/home_screen.dart';
import 'package:luminarapi/views/login_page.dart';
import 'package:luminarapi/views/myproducts.dart';
import 'package:luminarapi/views/profile_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List screens = [HomeScreen(), Myproducts(), ProfileScreen()];
  int num = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[num],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: num,
        onTap: (value) {
          num = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HOME"),
          BottomNavigationBarItem(
            icon: Icon(Icons.production_quantity_limits_rounded),
            label: "MY PRODUCTS",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "PROFILE"),
        ],
      ),
    );
  }
}
