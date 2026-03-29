import 'package:flutter/material.dart';

import 'Pages/home_page.dart';
// import 'Pages/cart_page.dart';
// import 'Pages/catalog_page.dart';
// import 'Pages/login_page.dart';
// import 'Pages/register_page.dart';
// import 'Pages/detail_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter-mebli',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
      // home: const CartPage(),
      // home: const CatalogPage(),
      // home: const LoginPage(),
      // home: const RegisterPage(),
      // home: const DetailPage(),
    );
  }
}

