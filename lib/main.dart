import 'package:flutter/material.dart';

import 'Pages/home_page.dart';
import 'Pages/cart_page.dart';
import 'Pages/catalog_page.dart';
import 'Pages/login_page.dart';
import 'Pages/register_page.dart';
import 'Pages/detail_page.dart';
import 'Pages/loading_screen.dart';
import 'Pages/ver_page.dart';
import 'Pages/num_page.dart';
import 'Pages/tab_bar.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter-app',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      builder: (context, child) {
        return Scaffold(
          backgroundColor: const Color(0xFF2C2C2C),
          body: Center(
            child: Container(
              width: 375,
              height: 812,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: child,
              ),
            ),
          ),
        );
      },
      initialRoute: '/',
      routes: {
        '/': (context) => const LoadingScreen(),
        '/login': (context) => const LoginPage(),
        '/num': (context) => const NumPage(),
        '/ver': (context) => const VerPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/catalog': (context) => const CatalogPage(),
        '/detail': (context) => const DetailPage(),
        '/cart': (context) => const CartPage(),
        '/customTabBar': (context) => const CustomBottomNavigationBar(),
      },
      // home:  const LoadingScreen(),
      // home: const HomePage(),
      // home: const CartPage(),
      // home: const CatalogPage(),
      // home: const LoginPage(),
      // home: const RegisterPage(),
      // home: const NumPage(),
      // home: const DetailPage(),
      // home: const VerPage(),
    );
  }
}

