import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                'assets/pas.png',
                width: 335,
                height: 315,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter the password',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF181725),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'It looks like you already have an account in this number. Please enter the password to proceed',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF7C7C7C),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF2F3F2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline, color: Color(0xFF7C7C7C)),
                  suffixIcon: Icon(Icons.visibility_outlined, color: Color(0xFF7C7C7C)),
                  hintText: 'Password',
                  hintStyle: TextStyle(fontSize: 16, color: Color(0xFF7C7C7C)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/register'); 
              },
              child: const Text(
                'Forgot Password?',
                style: TextStyle(
                  color: Color(0xFFF37A20),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            const Spacer(),
            Center(
              child: SizedBox(
                width: 343,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/ver'); 
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6CC51D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 24),
                      Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}