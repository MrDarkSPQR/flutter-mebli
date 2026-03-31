import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icon.png', 
              width: 140,
              height: 140,
            ),
            const SizedBox(height: 24), 
            const Text(
              "Grocery Plus",
              style: TextStyle(
                fontFamily: 'Poppins', 
                fontSize: 25,
                fontWeight: FontWeight.w500, 
                color: Color(0xFF2A2A30), 
              ),
            ),
          ],
        ),
      ),
    );
  }
}