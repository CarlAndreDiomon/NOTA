import 'package:flutter/material.dart';
import 'package:myflutter/pages/landing.dart';

void main() {
  runApp(const MyApp()); // Root widget
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // remove the debug word in upper right of screen
      title: 'Flutter Popup Demo',
      home: const Landing(), // Your actual page
    );
  }
}

