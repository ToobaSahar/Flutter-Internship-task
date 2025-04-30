import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'PrivateVault.dart';

class SecretLibraryPage extends StatefulWidget {
  final bool cameFromLockScreen; // Flag to track the source of navigation

  // Constructor to receive the flag
  const SecretLibraryPage({super.key, this.cameFromLockScreen = false});

  @override
  _SecretLibraryPageState createState() => _SecretLibraryPageState();
}

class _SecretLibraryPageState extends State<SecretLibraryPage> {
  List<String> selectedPhotos = [];
  List<String> selectedVideos = [];
  List<String> selectedMusic = [];

  @override
  void initState() {
    super.initState();

    // Fetch data from SharedPreferences only if coming from LockScreen
    if (widget.cameFromLockScreen) {
      _fetchDataFromStorage();
    }
  }


  // Fetch selected items from SharedPreferences
  Future<void> _fetchDataFromStorage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      selectedPhotos = prefs.getStringList('selectedPhotos') ?? [];
      selectedVideos = prefs.getStringList('selectedVideos') ?? [];
      selectedMusic = prefs.getStringList('selectedMusic') ?? [];
    });

    // Debugging to confirm fetched data
    print("Fetched Photos: $selectedPhotos");
    print("Fetched Videos: $selectedVideos");
    print("Fetched Music: $selectedMusic");
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: screenHeight * 0.15,
        title: Padding(
          padding: EdgeInsets.only(top: screenHeight * 0.005), // reduced from 0.02
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: screenWidth * 0.05),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.008), // reduced from 0.015
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Secret Library',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: screenWidth * 0.07,
                    ),
                  ),
                  Image.asset(
                    'assets/images/unlocked.png',
                    width: screenWidth * 0.055,
                    height: screenWidth * 0.055,
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.003), // reduced from 0.005
              Text(
                '${selectedPhotos.length} photos, ${selectedVideos.length} videos, ${selectedMusic.length} music files',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: screenWidth * 0.035,
                ),
              ),
            ],
          ),
        ),
        centerTitle: false,
      ),

      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: widget.cameFromLockScreen
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  if (!widget.cameFromLockScreen) ...[
                    Text(
                      "No Secret Files",
                      style: TextStyle(
                        fontSize: screenWidth * 0.07,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Text(
                      "Tap the 'Add Item' button to add secret\nphotos and videos.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                  if (selectedPhotos.isNotEmpty || selectedVideos.isNotEmpty || selectedMusic.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (selectedPhotos.isNotEmpty) ...[
                          Text('Photos', style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)),
                          SizedBox(height: screenHeight * 0.01),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: screenWidth * 0.025,
                              mainAxisSpacing: screenHeight * 0.015,
                              childAspectRatio: 1,
                            ),
                            itemCount: selectedPhotos.length,
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12), // rounded corners
                                child: Image.asset(
                                  selectedPhotos[index],
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: screenHeight * 0.025),
                        ],
                        if (selectedVideos.isNotEmpty) ...[
                          Text('Videos', style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)),
                          SizedBox(height: screenHeight * 0.01),
                          SizedBox(
                            height: screenHeight * 0.13,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: selectedVideos.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.only(right: screenWidth * 0.025),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: screenWidth * 0.2,
                                      height: screenWidth * 0.2,
                                      color: Colors.blueGrey,
                                      child: Icon(Icons.video_library, color: Colors.white, size: screenWidth * 0.07),
                                    ),
                                  ),

                                );
                              },
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.025),
                        ],
                        if (selectedMusic.isNotEmpty) ...[
                          Text('Music Files', style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.bold)),
                          SizedBox(height: screenHeight * 0.01),
                          SizedBox(
                            height: screenHeight * 0.13,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: selectedMusic.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.only(right: screenWidth * 0.025),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: screenWidth * 0.2,
                                      height: screenWidth * 0.2,
                                      color: Colors.green,
                                      child: Icon(Icons.music_note, color: Colors.white, size: screenWidth * 0.07),
                                    ),
                                  ),

                                );
                              },
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.025),
                        ],
                      ],
                    ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PrivateVaultPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4F83E9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white, size: screenWidth * 0.05),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      'Add Item',
                      style: TextStyle(
                        fontSize: screenWidth * 0.045,
                        color: Colors.white,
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
}