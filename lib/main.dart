import 'package:flutter/material.dart';
import 'package:project1/foodlist.dart';
//import 'package:project1/barang.dart';
//import 'package:project1/beli.dart';
//import 'package:project1/beli.dart';
//import 'package:project1/foodlist.dart';
import 'package:project1/gridbarang.dart';
import 'package:project1/home.dart';
//import 'package:project1/home.dart';
//import 'package:project1/foodlist.dart';
// import 'package:project1/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 33, 215, 87)),
          useMaterial3: true,
        ),
        home: const FoodList());
  }
}
