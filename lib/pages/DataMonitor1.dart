import 'package:flutter/material.dart';

class UnusedFilesScreen extends StatelessWidget {
  const UnusedFilesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> apps = [
      {'name': 'Chrome', 'icon': 'assets/images/chrome.png'},
      {'name': 'Facebook', 'icon': 'assets/images/facebook.png'},
      {'name': 'Instagram', 'icon': 'assets/images/instagram.png'},
      {'name': 'Snapchat', 'icon': 'assets/images/snapchat.png'},
      {'name': 'Skype', 'icon': 'assets/images/skype.png'},
      {'name': 'Tiktok', 'icon': 'assets/images/tiktok.png'},
      {'name': 'Whatsapp', 'icon': 'assets/images/whatsapp.png'},
      {'name': 'Youtube', 'icon': 'assets/images/youtube.png'},
    ];

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Unused Files',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04, // Responsive padding
              vertical: screenHeight * 0.02, // Responsive padding
            ),
            child: const Text(
              'Unused Files and Apps',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(screenWidth * 0.03), // Responsive margin
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListView.builder(
                padding: EdgeInsets.all(screenWidth * 0.02), // Responsive padding
                itemCount: apps.length,
                itemBuilder: (context, index) {
                  final app = apps[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: screenHeight * 0.02), // Responsive spacing
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4EAFF), // Light blue background for each app
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: screenWidth * 0.05, // Responsive icon size
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage(app['icon']),
                      ),
                      title: Text(
                        app['name'],
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: screenWidth * 0.04, // Responsive text size
                        ),
                      ),
                      trailing: Text(
                        '2 Days Ago',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth * 0.035, // Responsive text size
                          color: Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
