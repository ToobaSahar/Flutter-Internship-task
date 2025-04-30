import 'package:flutter/material.dart';
import 'DataMonitor1.dart';
import 'Screen11.dart';
import 'Screen15.dart'; // CleanupDashboard and ScanResultPage imports

class DataMonitorScreen extends StatefulWidget {
  const DataMonitorScreen({super.key});

  @override
  State<DataMonitorScreen> createState() => _DataMonitorScreenState();
}

class _DataMonitorScreenState extends State<DataMonitorScreen> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // Infinite rotation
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

    return Scaffold(
      backgroundColor: const Color(0xFF4F83E9),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.015,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const CleanupDashboard()),
                      );
                    },
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back, color: Colors.white, size: screenWidth * 0.06),
                        SizedBox(width: screenWidth * 0.025),
                        Text(
                          'Data Monitor',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.05,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),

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
                        children: [
                          Text(
                            "Scanning...",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.005),
                          Text(
                            "Scanning File Name",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.03,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // White Section
            Positioned(
              top: screenHeight * 0.28,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.05,
                  vertical: screenHeight * 0.025,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Unused Apps',
                      style: TextStyle(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    _buildAppRow('Snapchat', 'assets/images/snapchat.png', true, screenWidth),
                    SizedBox(height: screenHeight * 0.015),
                    _buildAppRow('Skype', 'assets/images/skype.png', true, screenWidth),
                    SizedBox(height: screenHeight * 0.015),
                    _buildAppRow('TikTok', 'assets/images/tiktok.png', true, screenWidth),
                    SizedBox(height: screenHeight * 0.015),

                    _buildAppRow(
                      'WhatsApp',
                      'assets/images/whatsapp.png',
                      false,
                      screenWidth,
                      isLoading: true,
                      rotationController: _rotationController,
                    ),

                    const Spacer(),

                    // Scanning Button
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const UnusedFilesScreen()),
                          );
                        },
                        child: Container(
                          width: screenWidth * 0.65,
                          height: screenHeight * 0.06,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF74C0FC), Color(0xFF3C8CE7)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Scanning....',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.04,
                            ),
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

  Widget _buildAppRow(
      String appName,
      String imagePath,
      bool isSelected,
      double screenWidth, {
        bool isLoading = false,
        AnimationController? rotationController,
      }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03, vertical: screenWidth * 0.025),
      decoration: BoxDecoration(
        color: const Color(0xFFE4EAFF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: screenWidth * 0.1,
            height: screenWidth * 0.1,
            fit: BoxFit.contain,
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Text(
              appName,
              style: TextStyle(
                fontSize: screenWidth * 0.04,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (isLoading && rotationController != null)
            AnimatedBuilder(
              animation: rotationController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: rotationController.value * 2 * 3.1416,
                  child: Image.asset(
                    'assets/images/Ellipse 16.png',
                    width: screenWidth * 0.05,
                    height: screenWidth * 0.05,
                  ),
                );
              },
            )
          else if (isSelected)
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'assets/images/Ellipse 14.png',
                  width: screenWidth * 0.06,
                  height: screenWidth * 0.06,
                ),
                Image.asset(
                  'assets/images/check.png',
                  width: screenWidth * 0.035,
                  height: screenWidth * 0.035,
                ),
              ],
            )
          else
            Icon(
              Icons.radio_button_unchecked,
              color: Colors.grey,
              size: screenWidth * 0.065,
            ),
        ],
      ),
    );
  }
}

/*class SlantedCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final clipPath = Path()..addOval(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.clipPath(clipPath);

    final leftGradientPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF679AFF), Color(0xFF4F83E9)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final rightSolidPaint = Paint()..color = Colors.blue.shade200;

    final leftPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.65, 0)
      ..lineTo(size.width * 0.35, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(leftPath, leftGradientPaint);

    final rightPath = Path()
      ..moveTo(size.width * 0.65, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.35, size.height)
      ..close();
    canvas.drawPath(rightPath, rightSolidPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}*/
