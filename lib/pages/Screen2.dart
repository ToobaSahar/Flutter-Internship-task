import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen3.dart'; // Adjust the path as needed

class StorageBoostPage extends StatefulWidget {
  const StorageBoostPage({super.key});

  @override
  State<StorageBoostPage> createState() => _StorageBoostPageState();
}

class _StorageBoostPageState extends State<StorageBoostPage> {
  int currentIndex = 0;
  final int totalPages = 3;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.02),

              // Main content
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final chartHeight = screenHeight * 0.3;
                    final topSpacing = screenHeight * 0.02;
                    final bottomSpacing = screenHeight * 0.03;
                    final remainingHeight = constraints.maxHeight - chartHeight - topSpacing - bottomSpacing;

                    return Column(
                      children: [
                        SizedBox(height: topSpacing),
                        const Text(
                          "More Storage Space",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(fontSize: 16, color: Colors.black),
                            children: [
                              TextSpan(
                                text: '+80% ',
                                style: TextStyle(
                                  color: Color(0xFF4F83E9),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: 'extra space for all your media\nwith cleanup',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: remainingHeight / 2),

                        // Chart
                        SizedBox(
                          height: chartHeight,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                left: screenWidth * 0.1,
                                bottom: 40,
                                top: 0,
                                width: 1,
                                child: Container(color: Colors.black),
                              ),
                              Positioned(
                                left: screenWidth * 0.1,
                                right: screenWidth * 0.1,
                                bottom: 40,
                                height: 1,
                                child: Container(color: Colors.black),
                              ),
                              Positioned(
                                left: screenWidth * 0.1,
                                right: screenWidth * 0.1,
                                bottom: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        _buildSegmentedBar(segmentCount: 4, color: Color(0xFFD9D9D9)),
                                        const SizedBox(height: 8),
                                        const SizedBox(
                                          width: 60,
                                          child: Text(
                                            "Before\nCleanup",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 13.5,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const SizedBox(height: 4),
                                        _buildSegmentedBar(segmentCount: 10, color: Color(0xFF4F83E9)),
                                        const SizedBox(height: 8),
                                        const SizedBox(
                                          width: 60,
                                          child: Text(
                                            "After\nCleanup",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 13.5,
                                              color: Color(0xFF4F83E9),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                // Align horizontally to the right bar ("After Cleanup")
                                left: screenWidth * 0.48, // Adjusted to match the blue bar's position
                                top: -20, // Stays just above the chart
                                child: _buildCommentLabel("80% Cleanup"),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: remainingHeight / 2),
                      ],
                    );
                  },
                ),
              ),

              // Next Button & Dots
              const SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.only(bottom: screenHeight * 0.04),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const EliminateDuplicatesPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF4F83E9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                          padding: EdgeInsets.symmetric(vertical: screenHeight * 0.018),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: _buildDot(active: index == currentIndex),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool active}) {
    return Container(
      width: active ? 12 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: active ? Color(0xFF4F83E9) : Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildSegmentedBar({required int segmentCount, required Color color}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: List.generate(segmentCount, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Container(
            width: 57,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        );
      }).reversed.toList(),
    );
  }

  Widget _buildCommentLabel(String text) {
    return Column(
      children: [
        Container(
          width: 106,
          height: 41,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Color(0xFF4F83E9),
            borderRadius: BorderRadius.circular(70),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        CustomPaint(
          size: const Size(28, 10),
          painter: _SpeechBubbleTailPainter(),
        ),
      ],
    );
  }
}

class _SpeechBubbleTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Color(0xFF4F83E9);
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
