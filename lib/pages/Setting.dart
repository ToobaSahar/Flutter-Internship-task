import 'package:flutter/material.dart';
import 'Screen11.dart';
import 'Widgets.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool usePin = true;
  bool removeAfterImport = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;
    final scale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: isTablet ? 120 : 100,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16, vertical: isTablet ? 14 : 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => CleanupDashboard()),
                    );
                  },
                ),

                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    'Setting',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: isTablet ? 26 * scale : 22 * scale,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16),
        children: [
          const SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(isTablet ? 28 : 20),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  'Unlock Unlimited Access',
                  style: TextStyle(
                    fontSize: isTablet ? 20 * scale : 18 * scale,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Enjoy unlimited access with ad-free features',
                  style: TextStyle(
                    fontSize: isTablet ? 16 * scale : 14 * scale,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4F83E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: isTablet ? 18 : 14,
                      ),
                    ),
                    child: Text(
                      'Add More',
                      style: TextStyle(
                        fontSize: isTablet ? 18 * scale : 16 * scale,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          const SectionTitle(title: 'For Developer'),
          LightBlueTile(
            child: CustomTile(
              title: 'More Apps From Us',
              imagePath: 'assets/images/review.png',
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(title: 'Email'),
          LightBlueTile(
            child: CustomTile(
              title: 'Sign In',
              imagePath: 'assets/images/sign-in.png',
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(title: 'Utilities'),
          LightBlueTile(
            child: CustomTile(
              title: 'Widgets',
              imagePath: 'assets/images/open.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WidgetsPage()),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(title: 'Secret Space'),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFEAF1FD),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchTile(
                  title: 'Use PIN',
                  imagePath: 'assets/images/lock.png',
                  value: usePin,
                  onChanged: (val) {
                    setState(() {
                      usePin = val;
                    });
                  },
                ),
                const Divider(height: 1, color: Colors.white),
                SwitchTile(
                  title: 'Remove After Import',
                  imagePath: 'assets/images/recycle-bin.png',
                  value: removeAfterImport,
                  onChanged: (val) {
                    setState(() {
                      removeAfterImport = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(title: 'Others'),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}

class CustomTile extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onTap;

  const CustomTile({super.key, required this.title, required this.imagePath, this.onTap});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;
    final scale = MediaQuery.of(context).textScaleFactor;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: isTablet ? 20 : 12),
      leading: Image.asset(
        imagePath,
        height: isTablet ? 32 : 24,
        width: isTablet ? 32 : 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: isTablet ? 17 * scale : 15 * scale,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: const Color(0xFFB7B7B7),
        size: isTablet ? 30 : 24,
      ),
      onTap: onTap,
    );
  }
}

class SwitchTile extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SwitchTile({
    super.key,
    required this.title,
    required this.imagePath,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;
    final scale = MediaQuery.of(context).textScaleFactor;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: isTablet ? 20 : 12),
      leading: Image.asset(
        imagePath,
        height: isTablet ? 32 : 24,
        width: isTablet ? 32 : 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: isTablet ? 17 * scale : 15 * scale,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.white,
        activeTrackColor: const Color(0xFF4F83E9),
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: Colors.grey,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onTap: () {
        onChanged(!value);
      },
    );
  }
}

class LightBlueTile extends StatelessWidget {
  final Widget child;
  const LightBlueTile({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
