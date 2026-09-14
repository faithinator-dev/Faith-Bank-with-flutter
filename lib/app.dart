import 'package:banking_homepage_ui/screens/ba_home.dart';
import 'package:flutter/material.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int selectedpageindex = 0;

  List<Widget> pagesApp = [
    BAHomeScreem(),
    Center(child: Text("search")),
    Center(child: Text("investment")),
    Center(child: Text("profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('App')),
      body: SafeArea(child: pagesApp[selectedpageindex]),
      bottomNavigationBar: BottomNavigationBar(
        type: .shifting,
        currentIndex: selectedpageindex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: (value) {
          // int indexSelected = selectedpageindex;
          setState(() {
            selectedpageindex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Chest",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
