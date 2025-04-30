import 'package:flutter/material.dart';

import 'IntruderSnap.dart';

class IntruderSnapsGalleryPage extends StatefulWidget {
  final bool showDialogOnStart; // ✨ NEW FLAG

  const IntruderSnapsGalleryPage({Key? key, this.showDialogOnStart = false}) : super(key: key);

  @override
  State<IntruderSnapsGalleryPage> createState() => _IntruderSnapsGalleryPageState();
}

class _IntruderSnapsGalleryPageState extends State<IntruderSnapsGalleryPage> {
  final List<String> snaps = [
    'assets/images/your_image.jpg',
    'assets/images/image-compression.png',
    'assets/images/charge2.png',
    'assets/images/charge3.png',
    'assets/images/charge4.png',
    'assets/images/your_image.jpg',
    'assets/images/image-compression.png',
    'assets/images/charge2.png',
    'assets/images/charge3.png',
    'assets/images/charge4.png',
    'assets/images/your_image.jpg',
    'assets/images/image-compression.png',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.showDialogOnStart) {
      Future.delayed(Duration.zero, () {
        _showDisableIntruderSnapDialog(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🎯 Get screen width once
    final screenWidth = MediaQuery.of(context).size.width;

    // 🎯 Decide crossAxisCount based on screen width
    int crossAxisCount = 2;
    if (screenWidth >= 1200) {
      crossAxisCount = 6;
    } else if (screenWidth >= 900) {
      crossAxisCount = 5;
    } else if (screenWidth >= 600) {
      crossAxisCount = 4;
    } else if (screenWidth >= 400) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Intruder Snaps',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onSelected: (value) {
              if (value == 'disable') {
                _showDisableIntruderSnapDialog(context);
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem<String>(
                  value: 'disable',
                  child: Text('Disable Intruder Snap'),

                ),
              ];
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: snaps.isEmpty
          ? const Center(
        child: Text(
          'No Intruder Snaps Found',
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
          ),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              double maxCrossAxisExtent = constraints.maxWidth / 3 - 16; // Ensures 3 per row with spacing
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: GridView.builder(
                  itemCount: snaps.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, // Exactly 3 items per row
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.9, // Adjust for image height
                  ),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        snaps[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              );

            },
          ),
        ),
      ),
    );
  }

  void _showDisableIntruderSnapDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 24.0),
          content: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFEBEE),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/intruder-snaps.png',
                      width: 60,
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Disable Intruder Snap?',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20.15,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Are you sure you want to disable the intruder snap feature?',
                    style: TextStyle(fontSize: 16.79,fontWeight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xFFC0D9FF),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          'No',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const IntruderSnapScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF4F83E9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          'Yes',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
