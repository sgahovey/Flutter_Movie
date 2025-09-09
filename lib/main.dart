import 'package:flutter/material.dart';
import 'package:sgflix/views/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: MonPage(),
    );
  }
}

class MonPage extends StatelessWidget {
  const MonPage({super.key});

  @override
 Widget build(BuildContext context) {
    return MaterialApp(title:'Flutter Demo', home : HomePage());
  }
}