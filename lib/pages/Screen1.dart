import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen2.dart'; // Make sure the path is correct

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  double totalStorage = 123; // in GB
  double? usedStorage = null; // Set to null intentionally

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to\nCleanup',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth * 0.065, // ~26 at 400px
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.04),

              // Icons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Image.asset(
                        'assets/images/photo-icon.png',
                        width: screenWidth * 0.15,
                        height: screenWidth * 0.15,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        'Photos',
                        style: TextStyle(fontSize: screenWidth * 0.04),
                      ),
                    ],
                  ),
                  SizedBox(width: screenWidth * 0.22),
                  Column(
                    children: [
                      Image.asset(
                        'assets/images/icloud-icon.png',
                        width: screenWidth * 0.15,
                        height: screenWidth * 0.15,
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        'iCloud',
                        style: TextStyle(fontSize: screenWidth * 0.04),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.04),

              // Static Progress Bar
              Container(
                width: screenWidth * 0.7,
                height: screenHeight * 0.045,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(screenHeight * 0.025),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFF9F9F),
                      Color(0xFFFF0000),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.015),
              Text(
                '${usedStorage?.toStringAsFixed(1) ?? '?'} of ${totalStorage.toInt()} GB used',
                style: TextStyle(fontSize: screenWidth * 0.04),
              ),

              SizedBox(height: screenHeight * 0.22),

              // Get Started Button
              SizedBox(
                width: screenWidth * 0.7, // Slightly smaller width
                height: screenHeight * 0.07, // Slightly smaller height
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/storageBoost');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F83E9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.045),
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
