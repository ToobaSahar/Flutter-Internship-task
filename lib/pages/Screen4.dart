import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen7.dart';

class SaveHoursPage extends StatelessWidget {
  const SaveHoursPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Making image width and height proportional based on standard screen width (~375)
    final imageWidth = screenWidth * (124 / 375); // 124px based on standard 375px width
    final imageHeight = screenHeight * (314 / 812); // 314px based on standard 812px height

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.06,
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.02),
              Text(
                "Save Hours",
                style: TextStyle(
                  fontSize: screenWidth * 0.055,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '9 Hours',
                      style: TextStyle(
                        color: Color(0xFF4F83E9),
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: ' gained per month with\nautomated clean ups',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: screenWidth * 0.035,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.035),

              // Centered Image with text overlay
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: imageWidth,
                    height: imageHeight,
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/images/square-group.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: imageHeight * 0.465, // adjust this value to move up or down
                    child: Text(
                      '-9h',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: screenWidth * 0.085,
                        height: 1.05,
                        letterSpacing: 0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),


              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StorageCleanupScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4F83E9),
                  minimumSize: Size(double.infinity, screenHeight * 0.065),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                child: Text(
                  "Next",
                  style: TextStyle(
                    fontSize: screenWidth * 0.045,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(active: false, screenWidth: screenWidth),
                  SizedBox(width: screenWidth * 0.015),
                  _buildDot(active: false, screenWidth: screenWidth),
                  SizedBox(width: screenWidth * 0.015),
                  _buildDot(active: true, screenWidth: screenWidth),
                ],
              ),
              SizedBox(height: screenHeight * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool active, required double screenWidth}) {
    return Container(
      width: active ? screenWidth * 0.03 : screenWidth * 0.015,
      height: screenWidth * 0.015,
      decoration: BoxDecoration(
        color: active ? Color(0xFF4F83E9) : Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
