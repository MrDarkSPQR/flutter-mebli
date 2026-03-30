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
            // Твоя картинка кошика
            Image.asset(
              'assets/icon.png', // Якщо ти створив папку images, то шлях буде 'assets/images/logo.png'
              width: 140,
              height: 140,
            ),
            const SizedBox(height: 24), // Відступ між картинкою і текстом
            // Текст під картинкою
            const Text(
              "Grocery Plus",
              style: TextStyle(
                fontFamily: 'Poppins', // Якщо шрифт не підключений, Флатер просто візьме стандартний
                fontSize: 25,
                fontWeight: FontWeight.w500, // Це і є Medium
                color: Color(0xFF2A2A30), // Темно-сизуватий колір з макета
              ),
            ),
          ],
        ),
      ),
    );
  }
}