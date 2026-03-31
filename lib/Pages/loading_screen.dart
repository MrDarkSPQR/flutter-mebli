import 'package:flutter/material.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();
    _navigateToNum(); 
  }

  Future<void> _navigateToNum() async {
    await Future.delayed(const Duration(seconds: 3)); 
    Navigator.pushReplacementNamed(context, '/num'); 
  }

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