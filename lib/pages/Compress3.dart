import 'package:flutter/material.dart';
import 'dart:math';

class CompressedPage extends StatefulWidget {
  final Map<String, String> video;

  const CompressedPage({required this.video, Key? key}) : super(key: key);

  @override
  State<CompressedPage> createState() => _CompressedPageState();
}

class _CompressedPageState extends State<CompressedPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Offset> _dots;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
    _dots = List.generate(8, (index) {
      final angle = (2 * pi * index) / 8;
      return Offset(cos(angle), sin(angle));
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedCheck() {
    return SizedBox(
      width: 180,
      height: 180,
      child: Image.asset(
        'assets/images/check-badge.png',
        fit: BoxFit.contain,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size
    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // Disable default back button
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(width: 8),
            const Text(
              'Compressed',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.06), // Dynamic padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10), // Smaller space at the top
            _buildAnimatedCheck(),
            const SizedBox(height: 20),
            // Video thumbnail without rounded corners
            Transform.translate(
              offset: const Offset(0, -20), // Move 20 pixels upwards
              child: Container(
                height: screenSize.height * 0.35, // Scales the image based on screen height
                width: screenSize.width * 0.8, // Scales the image based on screen width
                clipBehavior: Clip.hardEdge,
                decoration: const BoxDecoration(),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Display the passed image instead of the placeholder
                    Image.asset(
                      widget.video['image'] ?? '', // Use the passed image
                      fit: BoxFit.cover,
                    ),
                    const Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Video Size: 17 KB',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            // Download button
            SizedBox(
              width: screenSize.width * 0.9, // Make button width responsive
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4F83E9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  // Download logic here
                },
                child: const Text(
                  'Download',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
