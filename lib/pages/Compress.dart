import 'package:flutter/material.dart';
import 'Compress2.dart';

class CompressPage extends StatefulWidget {
  @override
  _CompressPageState createState() => _CompressPageState();
}

class _CompressPageState extends State<CompressPage> {
  int selectedIndex = 0;

  final List<Map<String, String>> videos = [
    {'image': 'assets/images/img1.png', 'duration': '01:20', 'size': '12 MB'},
    {'image': 'assets/images/img2.png', 'duration': '01:29', 'size': '12 MB'},
    {'image': 'assets/images/img3.png', 'duration': '00:30', 'size': '12 MB'},
    {'image': 'assets/images/img4.png', 'duration': '01:30', 'size': '12 MB'},
    {'image': 'assets/images/img5.png', 'duration': '00:45', 'size': '12 MB'},
    {'image': 'assets/images/img6.png', 'duration': '01:00', 'size': '12 MB'},
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;
    final double titleFontSize = isTablet ? 24 : 20;
    final double subtitleFontSize = isTablet ? 16 : 14;
    final double contentFontSize = isTablet ? 18 : 16;
    final double labelFontSize = isTablet ? 14 : 12;
    final double iconSize = isTablet ? 56 : 48;
    final double checkIconSize = isTablet ? 18 : 16;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(isTablet ? 120 : 100),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 0,
          flexibleSpace: Padding(
            padding: EdgeInsets.only(left: 16, right: 16, top: isTablet ? 50 : 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: isTablet ? 28 : 24),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Transform.translate(
                  offset: Offset(8, -6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Compress',
                        style: TextStyle(color: Colors.black, fontSize: titleFontSize),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '12.45 GB',
                        style: TextStyle(fontSize: subtitleFontSize, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: EdgeInsets.all(isTablet ? 20 : 16),
            decoration: BoxDecoration(
              color: Color(0xFF4F83E9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Compress your videos and save storage upto the',
                    style: TextStyle(color: Colors.white, fontSize: contentFontSize),
                  ),
                ),
                Text(
                  '7.66 GB',
                  style: TextStyle(
                    fontSize: contentFontSize + 2,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isTablet ? 3 : 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemCount: videos.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          videos[index]['image']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Center(
                        child: Icon(
                          Icons.play_circle_fill,
                          size: iconSize,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: selectedIndex == index
                            ? CircleAvatar(
                          radius: isTablet ? 14 : 12,
                          backgroundColor: Color(0xFF4F83E9),
                          child: Icon(
                            Icons.check,
                            size: checkIconSize,
                            color: Colors.white,
                          ),
                        )
                            : SizedBox.shrink(),
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            videos[index]['duration']!,
                            style: TextStyle(color: Colors.white, fontSize: labelFontSize),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            videos[index]['size']!,
                            style: TextStyle(color: Colors.white, fontSize: labelFontSize),
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CompressorPage(video: videos[selectedIndex]),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, isTablet ? 60 : 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                backgroundColor: Color(0xFF4F83E9),
              ),
              child: Text('Compress Video',
                  style: TextStyle(fontSize: isTablet ? 20 : 18, color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}
