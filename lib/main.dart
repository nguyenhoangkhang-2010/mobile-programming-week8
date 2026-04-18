import 'package:app_week_8/screens/mediascreen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: MediaScreen(),
      debugShowCheckedModeBanner: false
    );
  }
}