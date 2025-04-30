import 'dart:async';
import 'package:flutter/material.dart';

class SuccessfullyCleanedPage extends StatefulWidget {
  const SuccessfullyCleanedPage({Key? key}) : super(key: key);

  @override
  State<SuccessfullyCleanedPage> createState() => _SuccessfullyCleanedPageState();
}

class _SuccessfullyCleanedPageState extends State<SuccessfullyCleanedPage> with TickerProviderStateMixin {
  bool _showBottomAd = true;
  bool _showFeatureCards = false;
  bool _allowTapToNavigate = false;

  late final AnimationController _cardsAnimationController;
  late final Animation<Offset> _cardsSlideAnimation;

  @override
  void initState() {
    super.initState();

    _cardsAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _cardsSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _cardsAnimationController,
      curve: Curves.easeOut,
    ));

    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _showBottomAd = false;
        _showFeatureCards = true;
        _allowTapToNavigate = true;
      });
      _cardsAnimationController.forward();
    });
  }

  @override
  void dispose() {
    _cardsAnimationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (_allowTapToNavigate) {
      Navigator.pushReplacementNamed(context, '/screen12');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: Scaffold(
        backgroundColor: const Color(0xFF4F83E9),
        body: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.03,
                  vertical: screenHeight * 0.01,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    SizedBox(width: screenWidth * 0.01),
                    Text(
                      'Cleaned',
                      style: TextStyle(
                        fontSize: screenWidth * 0.045,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Badge image
              AnimatedPadding(
                duration: const Duration(milliseconds: 500),
                padding: EdgeInsets.only(
                  top: _showFeatureCards ? screenHeight * 0.015 : screenHeight * 0.05,
                ),
                child: Image.asset(
                  'assets/images/badge.png',
                  width: screenWidth * 0.4,
                  height: screenWidth * 0.4,
                ),
              ),

              SizedBox(height: screenHeight * 0.01),

              Text(
                'Successfully Cleaned',
                style: TextStyle(
                  fontSize: screenWidth * 0.05,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              // Feature Cards (Animated)
              AnimatedSlide(
                offset: _showFeatureCards ? Offset.zero : const Offset(0, 1),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: _showFeatureCards ? 1 : 0,
                  child: Column(
                    children: [
                      _buildFeatureCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        imagePath: 'assets/images/folder.png',
                        title: 'Clean Large Files',
                        description: "Clean your phone's large junk files to speed up your phone.",
                        gradientStartColor: const Color(0xFFFFE587),
                        gradientEndColor: const Color(0xFFFF9900),
                      ),
                      _buildFeatureCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        imagePath: 'assets/images/picture.png',
                        title: 'Clean Images',
                        description: "Clean your phone's temporary images to speed up your phone.",
                        gradientStartColor: const Color(0xFF5E95FF),
                        gradientEndColor: const Color(0xFF4F83E9),
                      ),
                      _buildFeatureCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        imagePath: 'assets/images/app-settings.png',
                        title: 'Clean App Data',
                        description: "Clean your phone's apps data to speed up your phone.",
                        gradientStartColor: const Color(0xFF23FF95),
                        gradientEndColor: const Color(0xFF03CE6D),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // Native Ad Section
              AnimatedOpacity(
                duration: const Duration(milliseconds: 500),
                opacity: _showBottomAd ? 1.0 : 0.0,
                child: _showBottomAd
                    ? Container(
                  height: screenHeight * 0.08,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE3F5FF),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Native Ad Display',
                    style: TextStyle(
                      fontSize: screenWidth * 0.04,
                      color: Colors.black87,
                    ),
                  ),
                )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required double screenWidth,
    required double screenHeight,
    required String imagePath,
    required String title,
    required String description,
    required Color gradientStartColor,
    required Color gradientEndColor,
  }) {
    // Reference width for scaling
    const double referenceWidth = 375.0;

    double buttonWidth = (137.35 / referenceWidth) * screenWidth;
    double buttonHeight = (37.97 / referenceWidth) * screenWidth;
    double buttonRadius = (67 / referenceWidth) * screenWidth;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenHeight * 0.01,
      ),
      child: Container(
        width: double.infinity,
        height: screenHeight * 0.18,
        padding: EdgeInsets.all(screenWidth * 0.025),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F5FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  imagePath,
                  width: screenWidth * 0.09,
                  height: screenWidth * 0.09,
                ),
                SizedBox(width: screenWidth * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: (17.87 / referenceWidth) * screenWidth,
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                          letterSpacing: 0,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.005),
                      Text(
                        description,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: (13.4 / referenceWidth) * screenWidth,
                          fontWeight: FontWeight.w400,
                          height: 22.33 / 13.4,
                          letterSpacing: 0,
                          color: Colors.black54,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Center(
              child: Container(
                height: buttonHeight,
                width: buttonWidth,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [gradientStartColor, gradientEndColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(buttonRadius),
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(buttonRadius),
                    ),
                  ),
                  child: Text(
                    "Clean Up",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: (15.63 / referenceWidth) * screenWidth,
                      height: 1.0,
                      letterSpacing: 0,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
