import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:cleaner/pages/Screen13.dart';
import 'Setting.dart';
import 'package:cleaner/widgets/Bottom_nav_bar.dart'; // Update path as needed


class CleanupDashboard extends StatefulWidget {
  const CleanupDashboard({super.key});

  @override
  State<CleanupDashboard> createState() => _CleanupDashboardState();
}

class _CleanupDashboardState extends State<CleanupDashboard> {

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFAEB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Cleanup',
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
                      color: const Color(0xFF4F83E9),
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
                            fontSize: screenWidth * 0.04,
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
                  '8 files · 14.56 GB of storage to clean up',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.035,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: screenWidth * 0.03),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.rotate(
                          angle: pi * 2,
                          child: SizedBox(
                            width: screenWidth * 0.55,
                            height: screenWidth * 0.55,
                            child: Image.asset(
                              'assets/images/Group 15.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.01),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatItem('77%', 'Memory Used', const Color(0xFF4F83E9)),
                        SizedBox(height: screenHeight * 0.015),
                        _buildStatItem('85%', 'Storage Used', const Color(0xFFFFB800)),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: screenWidth * 0.45,
                height: screenHeight * 0.07,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CleanerScanPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(screenWidth * 0.35),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/images/Rectangle 3.png'),
                        fit: BoxFit.fill,
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        'Clean Up',
                        style: TextStyle(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = screenWidth > 600 ? 3 : 2;
                    double childAspectRatio = screenWidth > 600 ? 1.4 : 1.2;
                    return GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: screenHeight * 0.015,
                      crossAxisSpacing: screenWidth * 0.025,
                      childAspectRatio: childAspectRatio,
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
                          iconBackground: Color(0x83E900),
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
                          iconBackground: Color(0x94EFC2),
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
                          iconBackground: Color(0xBCA8F8),
                          iconGradient: LinearGradient(
                            colors: [Color(0xFFA792FF), Color(0xFF5B33FE)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),

    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 15, height: 15, color: color),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(label),
          ],
        ),
      ],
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
