import 'dart:math';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:cleaner/pages/Screen13.dart';
import 'package:cleaner/widgets/Bottom_nav_bar.dart'; // Update path as needed
import 'Screen11.dart';
import 'Setting.dart';

class BoostPhoneDashboard extends StatefulWidget {
  const BoostPhoneDashboard({super.key});

  @override
  State<BoostPhoneDashboard> createState() => _BoostPhoneDashboardState();
}

class _BoostPhoneDashboardState extends State<BoostPhoneDashboard> {

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8FEFF),
              Color(0xFFC6F4FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.02),

                // Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Clean Up',
                      style: TextStyle(
                        fontSize: screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                        vertical: screenHeight * 0.008,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF4F83E9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.white, size: screenWidth * 0.04),
                          SizedBox(width: screenWidth * 0.01),
                          Text(
                            'Pro',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: screenHeight * 0.01),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Phone boost can speed up your device',
                    style: TextStyle(
                      fontSize: screenWidth * 0.035,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                // Circular CPU Usage Indicator
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: screenWidth * 0.5,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.rotate(
                            angle: pi * 2,
                            child: Image.asset(
                              'assets/images/blue-icon.png',
                              width: screenWidth * 0.5,
                              height: screenWidth * 0.5,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(width: 15, height: 15, color: Color(0xFF4F83E9)),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '77%',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth * 0.04,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text('Memory Used'),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Container(width: 15, height: 15, color: Color(0xFFFFB800)),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '85%',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth * 0.04,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text('RAM Used'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: screenHeight * 0.03),

                // Clean Up Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const CleanerScanPage()));
                  },
                  child: Container(
                    width: screenWidth * 0.55,
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.018,
                      horizontal: screenWidth * 0.04,
                    ),
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/images/cleanup (2).png'),
                        fit: BoxFit.fill,
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        'Clean Up',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth * 0.06,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                ),

                SizedBox(height: screenHeight * 0.03),

                // Feature Grid
                Expanded(
                  child: GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: screenHeight * 0.02,
                    crossAxisSpacing: screenWidth * 0.04,
                    childAspectRatio: 1.2,
                    children: const [
                      FeatureCard(
                        title: 'Large Files',
                        subtitle: 'Clean Up Large Files',
                        imageAsset: 'assets/images/folder-icon.png',
                        background: Color(0xFFD1EEFF),
                        iconBackground: Color(0xFF4F83E9),
                      ),
                      FeatureCard(
                        title: 'Images',
                        subtitle: 'Clean Up Images',
                        imageAsset: 'assets/images/image-icon.png',
                        background: Color(0xFFFFEEB2),
                        iconBackground: Color(0xFFFFE073),
                        iconGradient: LinearGradient(
                          colors: [Color(0xFFFFE073), Color(0xFFF08200)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      FeatureCard(
                        title: 'Clean Up',
                        subtitle: 'Clean Up Now',
                        imageAsset: 'assets/images/brush.png',
                        background: Color(0xFFCEFFE8),
                        iconBackground: Color(0xFF89FFC6),
                        iconGradient: LinearGradient(
                          colors: [Color(0xFF89FFC6), Color(0xFF00CE2D)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      FeatureCard(
                        title: 'Social App',
                        subtitle: 'Clean Up App Data',
                        imageAsset: 'assets/images/apps.png',
                        background: Color(0xFFEFEBFF),
                        iconBackground: Color(0xFFA792FF),
                        iconGradient: LinearGradient(
                          colors: [Color(0xFFA792FF), Color(0xFF5B33FE)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),

    );
  }
}

class FeatureCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imageAsset;
  final Color background;
  final Color iconBackground;
  final Gradient? iconGradient; // <-- ADD THIS

  const FeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.background,
    required this.iconBackground,
    this.iconGradient, // <-- ADD THIS
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}


class _FeatureCardState extends State<FeatureCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
      lowerBound: 0.95,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _controller.reverse();
  void _onTapUp(_) => _controller.forward();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.title} tapped')),
        );
      },
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _controller.forward,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 140,  // Reduced height of the container
          padding: const EdgeInsets.all(10),  // Adjusted padding to balance space
          decoration: BoxDecoration(
            color: widget.background,
            borderRadius: BorderRadius.circular(16),
            /*boxShadow: [
              BoxShadow(
                color: widget.iconBackground.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],*/
          ),
          child: Stack(
            children: [
              // Top-left image
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: widget.iconGradient, // <-- Use gradient if given
                    color: widget.iconGradient == null ? widget.iconBackground : null, // fallback to color
                    /*boxShadow: widget.iconGradient == null
                        ? [
                      BoxShadow(
                        color: widget.iconBackground.withOpacity(0.6),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                        : [],*/

                  ),

                  child: Image.asset(
                    widget.imageAsset,  // Display image instead of icon
                    width: 24,
                    height: 24,
                    color: Colors.white,
                  ),
                ),
              ),

              // Top-right reflection image
              Positioned(
                top: 8,
                right: 8,
                child: Image.asset(
                  widget.imageAsset,
                  width: 26,
                  height: 26,
                  color: widget.iconBackground.withOpacity(0.2),
                ),
              ),

              // Bottom-right faint image (existing)
              Positioned(
                bottom: 8,
                right: 8,
                child: Image.asset(
                  widget.imageAsset,
                  width: 28,
                  height: 28,
                  color: widget.iconBackground.withOpacity(0.2),
                ),
              ),

              // Centered Text
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(top: 36),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.subtitle,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}