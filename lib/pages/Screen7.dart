import 'package:flutter/material.dart';

import 'Screen11.dart';

class StorageCleanupScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05, // 5% padding for responsiveness
            vertical: screenHeight * 0.02, // 2% vertical padding
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Restore Purchase
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Restore Purchase",
                    style: TextStyle(
                      fontSize: screenWidth * 0.05, // Responsive font size
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.close),
                ],
              ),
              SizedBox(height: 20),

              // Clean Your Storage
              Center(
                child: Column(
                  children: [
                    Text(
                      "Clean Your Storage",
                      style: TextStyle(
                        fontSize: screenWidth * 0.075, // Responsive font size
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Get rid of what you do not need",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: screenWidth * 0.045, // Responsive font size
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              // Photos & iCloud
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStorageItem(
                      "Photos", "665", "assets/images/photo-icon.png"),
                  _buildStorageItem(
                      "iCloud", "325", "assets/images/icloud-icon.png"),
                ],
              ),
              SizedBox(height: 20),

              // Gradient Red Storage Bar with Matching Dimensions
              Center(
                child: Column(
                  children: [
                    Container(
                      width: screenWidth * 0.7, // 70% of screen width
                      height: 35,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFDADA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          children: [
                            FractionallySizedBox(
                              widthFactor: 1.0, // Change to 0.85 for 85% used
                              child: Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFFF9F9F), // Light red
                                      Color(0xFFFF0000), // Deep red
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Updated text using RichText for colored portions
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black, // Default color
                          fontWeight: FontWeight.w600,
                        ),
                        children: [
                          TextSpan(
                            text: "100", // The red portion
                            style: TextStyle(color: Color(0xFFC91414)),
                          ),
                          TextSpan(
                            text: " from 100% used",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Cleanup Pro Info Card
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Color(0xFFF2F2F2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Cleanup Pro",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Smart Cleaning, video compressor, secret storage,manage contracts, no ads and limits\n\nFree for 7 days, then ₨ 19200.00/week",
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              // Free trial toggle
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), // smaller padding
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Color(0xFFF2F2F2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Free trial enabled",
                      style: TextStyle(fontSize: screenWidth * 0.04,color: Colors.black), // Responsive font size
                    ),
                    Switch(
                      value: true,
                      onChanged: (_) {},
                      activeColor: Colors.white, // thumb (button)
                      activeTrackColor: Color(0xFF4F83E9), // track when ON
                      inactiveThumbColor: Color(0xFF675C5C), // optional: thumb when OFF
                      inactiveTrackColor: Color(0xFFF2F2F2), // optional: track when OFF
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // compact touch area
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // Payment Info Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timeline column with dots and line
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Color(0xFF675C5C),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 2,
                          height: 32,
                          color: Color(0xFF675C5C),
                        ),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Color(0xFF675C5C),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Due Today",
                              style: TextStyle(
                                fontSize: screenWidth * 0.05, // Responsive font size
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Color(0xFF0EF589),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "7 days free",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "₨ 0.00",
                              style: TextStyle(
                                fontSize: screenWidth * 0.045, // Responsive font size
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Due 13 April 2025",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "₨ 1900.00",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              // Get Started Button
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4F83E9),
                        minimumSize: Size(screenWidth * 0.7, 50), // Responsive width
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => CleanupDashboard()),
                        );
                      },
                      child: Text(
                        "Get Started",
                        style: TextStyle(fontSize: screenWidth * 0.05, color: Colors.white), // Responsive font size
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Secured with apple",
                      style: TextStyle(fontSize: screenWidth * 0.035, color: Colors.black), // Responsive font size
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStorageItem(String label, String count, String imagePath) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 70,
              height: 72,
              decoration: BoxDecoration(
                color: Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Image.asset(
                  imagePath,
                  width: 40,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: -6,
              right: -6,
              child: Container(
                width: 30, // Circular size
                height: 30, // Circular size
                decoration: BoxDecoration(
                  color: Color(0xFFE60707),
                  borderRadius: BorderRadius.circular(15), // Half of the size
                ),
                child: Center(
                  child: Text(
                    count,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 13),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
