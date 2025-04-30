import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'IntruderSnap1.dart';
import 'SecretLibrary.dart';

class PrivateVaultPage extends StatefulWidget {
  const PrivateVaultPage({super.key});

  @override
  State<PrivateVaultPage> createState() => _PrivateVaultPageState();
}

class _PrivateVaultPageState extends State<PrivateVaultPage> {
  final Set<int> selectedPhotoIndexes = {};
  final Set<int> selectedVideoIndexes = {};
  final Set<int> selectedMusicIndexes = {};

  final List<String> images = [
    'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg',
    'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg',
    'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg',
  ];

  final List<String> videoThumbnails = [
    'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg',
    'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg',
    'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg',
    'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg',
    'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg',
    'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg',
    'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg',
    'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg',
    'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg',
    'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg',
    'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg',
    'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg',
  ];

  final List<String> videoDurations = [
    '1:30',
    '2:15',
    '3:00',
    '4:05',
    '1:45',
    '2:30',
    '1:30',
    '2:15',
    '3:00',
    '4:05',
    '1:45',
    '2:30',
  ];

  final List<String> musicItems = [
    "Audio.mp3",
    "Famous Song.mp3",
    "Car Image.jpg",
    "Cricket Match.MOV",
    "Wallpaper.jpg",
    "Animation.mov",
    "Top 10 Famous Songs.mp3",
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: screenWidth * 0.05),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SecretLibraryPage()),
              );
            },
          ),
          title: Text(
            'Private Vault',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.045,
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(screenHeight * 0.08),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.02, vertical: screenHeight * 0.01),
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.015, vertical: screenHeight * 0.008),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(screenWidth * 0.06),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  color: Color(0xFF4F83E9),
                  borderRadius: BorderRadius.circular(screenWidth * 0.05),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,
                labelStyle: TextStyle(fontSize: screenWidth * 0.04, fontWeight: FontWeight.bold),
                unselectedLabelStyle: TextStyle(fontSize: screenWidth * 0.04, fontWeight: FontWeight.bold),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: "Photos"),
                  Tab(text: "Videos"),
                  Tab(text: "Music"),
                ],
              ),
            ),
          ),
        ),
        backgroundColor: Colors.white,
        body: TabBarView(
          children: [
            _buildPhotosTab(screenWidth, screenHeight),
            _buildVideosTab(screenWidth, screenHeight),
            _buildMusicTab(screenWidth, screenHeight),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotosTab(double screenWidth, double screenHeight) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.only(top: screenHeight * 0.01),
            children: [
              _buildSectionWithTitle("Screenshots", images, selectedPhotoIndexes, screenWidth, screenHeight),
              _buildSectionWithTitle("Camera", images, selectedPhotoIndexes, screenWidth, screenHeight),
              _buildSectionWithTitle("Whatsapp", images, selectedPhotoIndexes, screenWidth, screenHeight),
            ],
          ),
        ),
        _buildAddButton("Add Images", images, screenWidth, screenHeight),
      ],
    );
  }

  Widget _buildVideosTab(double screenWidth, double screenHeight) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(screenWidth * 0.025),
            itemCount: videoThumbnails.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              bool isSelected = selectedVideoIndexes.contains(index);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      selectedVideoIndexes.remove(index);
                    } else {
                      selectedVideoIndexes.add(index);
                    }
                  });
                },
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(screenWidth * 0.025),
                      child: Image.asset(
                        videoThumbnails[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                    if (isSelected)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(screenWidth * 0.025),
                        ),
                        child: Center(
                          child: Icon(Icons.check_circle, color: Color(0xFF4F83E9), size: screenWidth * 0.07),
                        ),
                      ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Icon(Icons.play_arrow, color: Colors.white, size: screenWidth * 0.08),
                    ),
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02, vertical: screenHeight * 0.005),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(screenWidth * 0.02),
                        ),
                        child: Text(
                          videoDurations[index], // Safe looping
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        _buildAddButton("Add Videos", videoThumbnails, screenWidth, screenHeight),
      ],
    );
  }

  Widget _buildMusicTab(double screenWidth, double screenHeight) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: musicItems.length,
            itemBuilder: (context, index) {
              bool isSelected = selectedMusicIndexes.contains(index);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      selectedMusicIndexes.remove(index);
                    } else {
                      selectedMusicIndexes.add(index);
                    }
                  });
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.01),
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03, vertical: screenHeight * 0.02),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue.withOpacity(0.4) : Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/music.png', // Specify your path to the image here
                        height: screenWidth * 0.06,
                        width: screenWidth * 0.06,
                        color: Colors.black,
                      ),
                      SizedBox(width: screenWidth * 0.03),
                      Expanded(
                        child: Text(
                          musicItems[index],
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: screenWidth * 0.04),
                        ),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle, color: Color(0xFF4F83E9), size: screenWidth * 0.06),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        _buildAddButton("Add Music", musicItems, screenWidth, screenHeight),
      ],
    );
  }

  Widget _buildAddButton(String text, List<String> itemList, double screenWidth, double screenHeight) {
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.04),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () async {
            if (selectedPhotoIndexes.isEmpty &&
                selectedVideoIndexes.isEmpty &&
                selectedMusicIndexes.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select at least one item")),
              );
              return;
            }

            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setStringList('selectedPhotos', selectedPhotoIndexes.map((i) => images[i]).toList());
            await prefs.setStringList('selectedVideos', selectedVideoIndexes.map((i) => videoThumbnails[i]).toList());
            await prefs.setStringList('selectedMusic', selectedMusicIndexes.map((i) => musicItems[i]).toList());

            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LockScreenSetup(cameFromPrivateVault: true),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF4F83E9),
            padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(screenWidth * 0.08),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: screenWidth * 0.045),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionWithTitle(String title, List<String> imagePaths, Set<int> selectedIndexes, double screenWidth, double screenHeight) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.01),
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: screenHeight * 0.01),
            child: Text(
              title,
              style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("5 Photos", style: TextStyle(fontSize: screenWidth * 0.04,color: Color(0xFF4F83E9), fontWeight: FontWeight.bold)),
              Text("See All", style: TextStyle(fontSize: screenWidth * 0.035, color: Color(0xFF4F83E9), fontWeight: FontWeight.w500)),
            ],
          ),
          SizedBox(height: screenHeight * 0.01),
          _buildImageGridStatic(imagePaths, selectedIndexes, screenWidth),
        ],
      ),
    );
  }

  Widget _buildImageGridStatic(List<String> imagePaths, Set<int> selectedIndexes, double screenWidth) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: imagePaths.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        bool isSelected = selectedIndexes.contains(index);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                selectedIndexes.remove(index);
              } else {
                selectedIndexes.add(index);
              }
            });
          },
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(screenWidth * 0.03),
                child: Image.asset(
                  imagePaths[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              if (isSelected)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  ),
                  child: Center(
                    child: Icon(Icons.check_circle, color: Color(0xFF4F83E9), size: screenWidth * 0.07),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
