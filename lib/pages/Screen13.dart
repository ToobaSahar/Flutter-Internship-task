import 'package:flutter/material.dart';
import 'package:cleaner/pages/Screen11.dart';
import 'package:cleaner/pages/Screen14.dart';
import 'package:cleaner/pages/ChargingAnimation.dart'; // 👈 Added import
import 'package:cleaner/pages/EmailCleaner.dart';
import 'package:cleaner/pages/Compress.dart';

import '../widgets/Bottom_nav_bar.dart';
import 'AppLock.dart';
import 'Compress.dart';
import 'Contacts.dart';
import 'DataMonitor.dart';
import 'IntruderSnap.dart';
import 'MediaRecovery.dart';
import 'SecretLibrary.dart';
import 'Setting.dart';

class FeaturesPage extends StatefulWidget {
  const FeaturesPage({super.key});

  @override
  State<FeaturesPage> createState() => _FeaturesPageState();
}

class _FeaturesPageState extends State<FeaturesPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Features',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Top Features',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.9,
              children: [
                FeatureCard(
                  title: 'Charging\nAnimation',
                  imagePath: 'assets/images/battery.png',
                  background: const Color(0xFFE3F5FF),
                  iconBackground: const Color(0xB5CDFD),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChargingAnimationPage(),
                      ),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Email\nClean Up',
                  imagePath: 'assets/images/email.png',
                  background: const Color(0xFFFFF2C6),
                  iconBackground: const Color(0xFDDC8A),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const EmailCleanerPage()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Compressor',
                  imagePath: 'assets/images/image-compression.png',
                  background: const Color(0xFFE3FFF2),
                  iconBackground: const Color(0x94EFC2),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  CompressPage()),
                    );
                  },
                ),

              ],
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: FractionallySizedBox(
              widthFactor: 1.0,
              child: SizedBox(
                height: 60,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFFE3F5FF),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Center(
                    child: Text(
                      'Banner Ad Display',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Other Features',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.9,
              children: [
                FeatureCard(
                  title: 'Application\nLock',
                  imagePath: 'assets/images/app-lock.png',
                  background: const Color(0xFFD3EAFF),
                  iconBackground: const Color(0xFFE5F1),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AppLockPage()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Contacts',
                  imagePath: 'assets/images/contacts.png',
                  background: Color(0xFFFFE5F1),
                  iconBackground: Color(0xFFA6C8),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ContactsPermissionScreen()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Intruder\nSnaps',
                  imagePath: 'assets/images/intruder-snaps.png',
                  background: Color(0xFFFFEBE3),
                  iconBackground: Color(0xFF8686),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => IntruderSnapScreen()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Data\nMonitor',
                  imagePath: 'assets/images/data-monitor.png',
                  background: Color(0xFFE8EDEB),
                  iconBackground: Color(0x94EFC2),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DataMonitorScreen()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Your Secret\nSpace',
                  imagePath: 'assets/images/key-lock.png',
                  background: Color(0xFFD5D6FF),
                  iconBackground: Color(0xFFA6C8),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>   SecretLibraryPage()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Media\nRecovery',
                  imagePath: 'assets/images/folder.png',
                  background: Color(0xFFFFEDBD),
                  iconBackground: Color(0xFDDC8A),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  MediaRecoveryPage()),
                    );
                  },
                ),
                FeatureCard(
                  title: 'Connections',
                  imagePath: 'assets/images/connections.png',
                  background: Color(0xFFE3F5FF),
                  iconBackground: Color(0x94EFC2),

                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final Color background;
  final Color iconBackground;
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.background,
    required this.iconBackground,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
              () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$title tapped')),
            );
          },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: iconBackground.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              imagePath,
              width: 45,
              height: 45,
              fit: BoxFit.contain,
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
