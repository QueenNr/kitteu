import 'package:flutter/material.dart';
import 'package:toast/page/beranda_page.dart';
import 'package:toast/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String summary = "";
  String experience = "";

  late List<Widget> _page;

  int currentPage = 0;

  @override
  void initState() {
    super.initState();
  }

  @override 
  Widget build(BuildContext context) {
    // Rebuild _page setiap kali state berubah dengan nilai terbaru
    _page = [
      BerandaPage(
        onSubmit: (sum, exp) {
          setState(() {
            summary = sum;
            experience = exp;
          });
        },
        onDelete: () {
          setState(() {
            summary = "";
            experience = "";
          });
        },
      ),
      ProfilePage(
        summary: summary,
        experience: experience,
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.blue,
            ),
          ]
        ), 
      )
    );
  }
}