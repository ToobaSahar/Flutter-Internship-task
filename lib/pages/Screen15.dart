import 'package:flutter/material.dart';
import 'package:cleaner/widgets/WhiteSection.dart';

class ScanResultPage extends StatelessWidget {
  const ScanResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;
    final screenWidth = size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFF1F1F), // iOS red
      body: SafeArea(
        child: Column(
          children: [
            // Top AppBar Title
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.02,
                left: screenWidth * 0.04,
                right: screenWidth * 0.04,
                bottom: screenHeight * 0.02,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // Go back when arrow is tapped
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: screenWidth * 0.05, // Responsive size
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Cleaner',
                    style: TextStyle(
                      fontFamily: 'Inter', // Use the 'Inter' font
                      color: Colors.white,
                      fontSize: screenWidth * 0.065, // Responsive size for "Cleaner"
                      fontWeight: FontWeight.w700, // Weight 700
                      letterSpacing: 0, // Letter spacing 0
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenHeight * 0.03),

            // Big Storage Text
            Column(
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(height: 1.0),
                    children: [
                      TextSpan(
                        text: '100',
                        style: TextStyle(
                          fontFamily: 'Inter', // Use the 'Inter' font
                          color: Colors.white,
                          fontSize: screenWidth * 0.167, // Responsive size for "100 MBs"
                          fontWeight: FontWeight.w700, // Weight 700
                          letterSpacing: 0, // Letter spacing 0
                        ),
                      ),
                      WidgetSpan(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: screenWidth * 0.005,
                            bottom: screenHeight * 0.002, // Adjusted to align with "100"
                          ),
                          child: Text(
                            'MBs',
                            style: TextStyle(
                              fontFamily: 'Inter', // Use the 'Inter' font
                              color: Colors.white,
                              fontSize: screenWidth * 0.052, // Responsive size for "MBs"
                              fontWeight: FontWeight.w700, // Weight 700
                              letterSpacing: 0, // Letter spacing 0
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                Text(
                  'Data Found',
                  style: TextStyle(
                    fontFamily: 'Inter', // Use the 'Inter' font
                    color: Colors.white,
                    fontSize: screenWidth * 0.052, // Responsive size for "Data Found"
                    fontWeight: FontWeight.w500, // Weight 500
                    letterSpacing: 0, // Letter spacing 0
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.03),

            // Use the external WhiteSection widget
            Expanded(
              child: CleanerWhiteSection(rotationController: null), // Pass null if rotationController isn't needed
            ),
          ],
        ),
      ),
    );
  }
}
