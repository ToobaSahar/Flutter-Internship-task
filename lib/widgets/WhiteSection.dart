import 'package:flutter/material.dart';

import '../pages/Screen16.dart'; // Import the CleaningPage

class CleanerWhiteSection extends StatelessWidget {
  final AnimationController? rotationController; // Nullable controller

  // Constructor to accept rotationController
  const CleanerWhiteSection({Key? key, this.rotationController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.02),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: screenHeight * 0.015),
            child: Column(
              children: [
                _buildFileRow('Remaining Files', 'assets/images/remaining.png', const Color(0xFF4F83E9), screenWidth, rotationController, sizeText: '20 MBs'),
                SizedBox(height: screenHeight * 0.02),
                _buildFileRow('Advertisement Files', 'assets/images/no-ads.png', const Color(0xFF4F83E9), screenWidth, rotationController, sizeText: '50 MBs'),
                SizedBox(height: screenHeight * 0.02),
                _buildFileRow('Outdated APK Files', 'assets/images/android.png', Colors.lightBlueAccent, screenWidth, rotationController, sizeText: '10 MBs', isOutdatedApk: true),
                SizedBox(height: screenHeight * 0.02),
                _buildFileRow('Cached Files', 'assets/images/bin.png', const Color(0xFF39BDE2), screenWidth, rotationController, sizeText: '20 MBs'),
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          const Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: -screenWidth * 0.05),
            child: Container(
              height: screenHeight * 0.13,
              width: screenWidth,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0x73E3F5FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Native Ad Display',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.02),
          // Change the text and navigate if rotationController is null
          rotationController == null
              ? GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CleaningPage()), // Navigate to CleaningPage()
              );
            },
            child: Container(
              width: screenWidth * 0.6,
              height: screenHeight * 0.065,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF4F83E9),
                    Color(0xFF679AFF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Clean Up', // Text changes to Clean Up
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          )
              : Container(
            width: screenWidth * 0.6,
            height: screenHeight * 0.065,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4F83E9),
                  Color(0xFF679AFF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Scanning....',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildFileRow(
      String title,
      String imagePath,
      Color dotColor,
      double screenWidth,
      AnimationController? rotationController, {
        bool isOutdatedApk = false,
        required String sizeText, // Added required parameter for the size text
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              imagePath,
              width: screenWidth * 0.08,
              height: screenWidth * 0.08,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        rotationController == null
            ? Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'assets/images/Ellipse 14.png',
                  width: screenWidth * 0.06,
                  height: screenWidth * 0.06,
                  fit: BoxFit.contain,
                ),
                Image.asset(
                  'assets/images/check.png',
                  width: screenWidth * 0.04,
                  height: screenWidth * 0.04,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            const SizedBox(width: 5),
            Text(
              sizeText, // Add the size text next to the check and ellipse image
              style: TextStyle(fontSize: screenWidth * 0.04, fontWeight: FontWeight.w500),
            ),
          ],
        )
            : Container(
          width: screenWidth * 0.06,
          height: screenWidth * 0.06,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
          child: isOutdatedApk && rotationController != null
              ? RotationTransition(
            turns: rotationController!,
            child: Image.asset(
              'assets/images/Ellipse 16.png',
              width: screenWidth * 0.06,
              height: screenWidth * 0.06,
            ),
          )
              : null,
        ),
      ],
    );
  }
}
