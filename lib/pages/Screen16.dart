import 'dart:async';
import 'package:flutter/material.dart';

class CleaningPage extends StatefulWidget {
  const CleaningPage({Key? key}) : super(key: key);

  @override
  State<CleaningPage> createState() => _CleaningPageState();
}

class _CleaningPageState extends State<CleaningPage> {
  double _progress = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startFakeCleaning();
  }

  void _startFakeCleaning() {
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        if (_progress < 1.0) {
          _progress += 0.02;
        } else {
          _timer.cancel();
          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.pushReplacementNamed(context, '/screen17');
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    return Scaffold(
      backgroundColor: Color(0xFF4F83E9),
      body: SafeArea(
        child: Column(
          children: [
            // AppBar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.02,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Cleaning',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: screenHeight * 0.04),

            Stack(
              alignment: Alignment.center,
              children: [
                // Outer Blue Gradient Circle
                Container(
                  width: screenWidth * 0.78,
                  height: screenWidth * 0.78,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        Color(0xFFA0BFF6),
                        Color(0xFFBECEE8),
                        Color(0x6196ACD8),
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFA0BFF6),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/Ellipse 17.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                // Center Recycle Image
                Image.asset(
                  'assets/images/recycle.png',
                  width: screenWidth * 0.32,
                  height: screenWidth * 0.32,
                  fit: BoxFit.contain,
                ),

                // Spread Out Icons Around Recycle Image
                Positioned(
                  bottom: screenHeight * 0.34,
                  left: screenWidth * 0.18, // moved slightly right
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/folder-1.png',
                      width: screenWidth * 0.09,
                      height: screenWidth * 0.09,
                    ),
                  ),
                ),

                Positioned(
                    top: screenHeight * 0.012,
                    right: screenWidth * 0.16,   // moved further right
                  child: Opacity(
                    opacity: 0.8, // Adjust as needed
                    child: Image.asset(
                    'assets/images/bell.png',
                    width: screenWidth * 0.085,
                    height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  top: screenHeight * 0.28,
                  right: screenWidth * 0.05,
                  child: Opacity(
                    opacity: 0.8, // Adjust as needed
                    child: Image.asset(
                    'assets/images/file-1.png',
                    width: screenWidth * 0.085,
                    height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  bottom: screenHeight * 0.26, // lowered from 0.32 to 0.26
                  right: screenWidth * 0.06,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/setting-1.png',
                      width: screenWidth * 0.085,
                      height: screenWidth * 0.085,
                    ),
                  ),
                ),

                Positioned(
                  bottom: screenHeight * 0.25,
                  left: screenWidth * 0.09,
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                    'assets/images/search.png',
                    width: screenWidth * 0.085,
                    height: screenWidth * 0.085,
                    ),
                  ),
                ),
                Positioned(
                  bottom: screenHeight * 0.20,  // Lower it a bit
                  left: screenWidth * 0.25,     // Move slightly inward
                  child: Opacity(
                    opacity: 0.8,
                    child: Image.asset(
                      'assets/images/folder-2.png',
                      width: screenWidth * 0.09,
                      height: screenWidth * 0.09,
                    ),
                  ),
                ),

                Positioned(
                  top: screenHeight * 0.28,
                  left: screenWidth * 0.05,
                  child: Opacity(
                    opacity: 0.8, // Adjust as needed
                    child: Image.asset(
                    'assets/images/photo-1.png',
                    width: screenWidth * 0.095,
                    height: screenWidth * 0.095,
                    ),
                  ),
                ),
              ],
            ),



            SizedBox(height: screenHeight * 0.04),

            // Cleaning Progress Text
            Column(
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(height: 1.0),
                    children: [
                      TextSpan(
                        text: (_progress * 100).toInt().toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      WidgetSpan(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 2, bottom: 4),
                          child: Text(
                            ' MBs',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Data cleanup',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // Footer
            Container(
              height: screenHeight * 0.07,
              width: double.infinity,
              color: const Color(0xFFE3F5FF),
              alignment: Alignment.center,
              child: const Text(
                'Native Ad Display',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
