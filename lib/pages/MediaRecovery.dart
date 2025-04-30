import 'package:flutter/material.dart';

import 'PhotoRecovery.dart';

class MediaRecoveryPage extends StatelessWidget {
  const MediaRecoveryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width; // ✨
    final screenHeight = MediaQuery.of(context).size.height; // ✨

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(width: screenWidth * 0.01), // ✨ Responsive spacing
            const Text(
              'Media Recovery',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20, // Good size
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05), // ✨ Responsive padding
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.02), // ✨ Responsive height
            RecoveryTile(
              imagePath: 'assets/images/photo-gallery .png',
              title: 'Photos Recovery',
              subtitle: '15 photos found',
              color: const Color(0xFFDDF3FF),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PhotoRecovery()),
                );
              },
            ),
            SizedBox(height: screenHeight * 0.02),
            RecoveryTile(
              imagePath: 'assets/images/play-button.png',
              title: 'Videos Recovery',
              subtitle: '05 videos found',
              color: const Color(0xFFE5DFFF),
              onTap: () {
                // Navigate to Videos Recovery screen
              },
            ),
            SizedBox(height: screenHeight * 0.02),
            RecoveryTile(
              imagePath: 'assets/images/playlist.png',
              title: 'Music Recovery',
              subtitle: '04 songs found',
              color: const Color(0xFFE1EEB2),
              onTap: () {
                // Navigate to Music Recovery screen
              },
            ),
          ],
        ),
      ),
    );
  }
}

class RecoveryTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const RecoveryTile({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width; // ✨
    final screenHeight = MediaQuery.of(context).size.height; // ✨

    return Padding(
      padding: EdgeInsets.only(bottom: screenHeight * 0.02), // ✨
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.03,
          ), // ✨ Responsive padding
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: screenWidth * 0.12, // ✨ Responsive image size
                height: screenWidth * 0.12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.05), // ✨ Responsive spacing
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: screenWidth * 0.05, // ✨ Responsive font size
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.005),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: screenWidth * 0.04, // ✨ Responsive font size
                        color: Colors.black54,
                      ),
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
}
