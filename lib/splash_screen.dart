import 'dart:async'; 
import 'package:flutter/material.dart';
import 'home_screen.dart'; 

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final Color ovoPurple = Color.fromARGB(255, 255, 255, 255);

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    Timer(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ovoPurple,
      body: Center(
        child: Container(
          width: 200, 
          child: Image.asset(
            'assets/logo.png', 
          ),
        ),
      ),
    );
  }
}