import 'dart:async';
import 'package:flutter/material.dart';
import '../viewModel/bottom_nav.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String text = "NETFLIX";
  String strtText = "";
  bool loader = false;
  @override
  void initState() {
    super.initState();
    textAnimation();
  }

  void textAnimation() {
    int index = 0;
    Timer.periodic(Duration(milliseconds: 500), (timer) {
      if (index < text.length) {
        setState(() {
          strtText = strtText + text[index];
        });
        index++;
      } else {
        timer.cancel();
        setState(() {
          loader = true;
        });
        Future.delayed(Duration(seconds: 3), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const BottomNavScreen()),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              strtText,
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontSize: 60,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 50),
            if (loader)
              CircularProgressIndicator(color: Theme.of(context).primaryColor),
          ],
        ),
      ),
    );
  }
}
