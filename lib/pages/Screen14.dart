import 'package:flutter/material.dart';
import 'Screen11.dart';
import 'Screen15.dart'; // <-- Add your actual screen 15 import here

class CleanerScanPage extends StatefulWidget {
  const CleanerScanPage({super.key});

  @override
  State<CleanerScanPage> createState() => _CleanerScanPageState();
}

class _CleanerScanPageState extends State<CleanerScanPage> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(); // continuously rotate
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return  Scaffold(
        backgroundColor: const Color(0xFF4F83E9),
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  // Header
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.012),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const CleanupDashboard()),
                        );
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.arrow_back, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            'Cleaner',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // Scanning Image
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/images/Group 1 1.png',
                        width: screenWidth * 0.8,
                        height: screenWidth * 0.8,
                        fit: BoxFit.contain,
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: screenHeight * 0.1),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: const [
                            Text(
                              "Scanning...",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Scanning File Name",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),

              // White Section
              Positioned(
                top: screenHeight * 0.30,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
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
                            _buildFileRow('Remaining Files', 'assets/images/remaining.png', const Color(0xFF4F83E9), iconSize: screenWidth * 0.08, circleSize: screenWidth * 0.06),
                            SizedBox(height: screenHeight * 0.02),
                            _buildFileRow('Advertisement Files', 'assets/images/no-ads.png', const Color(0xFF4F83E9), iconSize: screenWidth * 0.08, circleSize: screenWidth * 0.06),
                            SizedBox(height: screenHeight * 0.02),
                            _buildFileRow('Outdated APK Files', 'assets/images/android.png', Colors.lightBlueAccent, isOutdatedApk: true, iconSize: screenWidth * 0.08, circleSize: screenWidth * 0.06),
                            SizedBox(height: screenHeight * 0.02),
                            _buildFileRow('Cached Files', 'assets/images/bin.png', const Color(0xFF39BDE2), iconSize: screenWidth * 0.09, circleSize: screenWidth * 0.06),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      const Spacer(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: -screenWidth * 0.05), // cancel parent padding
                        child: Container(
                          height: screenHeight * 0.13, // Responsive height ~106px
                          width: screenWidth, // Full width
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0x73E3F5FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Native Ad Display',
                            style: TextStyle(
                              fontSize: screenWidth * 0.045, // Responsive font size
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.02),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ScanResultPage()),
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
                            'Scanning....',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  }

  Widget _buildFileRow(
      String title,
      String imagePath,
      Color dotColor, {
        bool isOutdatedApk = false,
        double iconSize = 24,
        double circleSize = 18,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              imagePath,
              width: iconSize,
              height: iconSize,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        isOutdatedApk
            ? RotationTransition(
          turns: _rotationController,
          child: Image.asset(
            'assets/images/Ellipse 16.png',
            width: circleSize,
            height: circleSize,
          ),
        )
            : Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}
