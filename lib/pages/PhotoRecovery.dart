import 'package:flutter/material.dart';

class PhotoRecovery extends StatefulWidget {
  const PhotoRecovery({super.key});

  @override
  _PhotoRecoveryState createState() => _PhotoRecoveryState();
}

class _PhotoRecoveryState extends State<PhotoRecovery> {
  Set<int> selectedIndexes = {};

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> apps = [
      {'name': 'img1', 'icon': 'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg'},
      {'name': 'img2', 'icon': 'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg'},
      {'name': 'img3', 'icon': 'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg'},
      {'name': 'img4', 'icon': 'assets/images/0c7ad296f43e153d0cbb05f2d8945b01b80636a5.jpg'},
      {'name': 'img5', 'icon': 'assets/images/60593407b08394cd2d72b6870c137c35a24e936a.jpg'},
      {'name': 'img6', 'icon': 'assets/images/bbd1d161b26764106413f89f9115146610967322.jpg'},
      {'name': 'img7', 'icon': 'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg'},
      {'name': 'img8', 'icon': 'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg'},
      {'name': 'img9', 'icon': 'assets/images/0d746f81eca5f60672358d2ff2f81159800017db.jpg'},
      {'name': 'img10', 'icon': 'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg'},
      {'name': 'img11', 'icon': 'assets/images/042986367e9a138d6d3a6eecc247e0c72b03ef3d.jpg'},
      {'name': 'img12', 'icon': 'assets/images/0c7ad296f43e153d0cbb05f2d8945b01b80636a5.jpg'},
      {'name': 'img13', 'icon': 'assets/images/60593407b08394cd2d72b6870c137c35a24e936a.jpg'},
      {'name': 'img14', 'icon': 'assets/images/bbd1d161b26764106413f89f9115146610967322.jpg'},
      {'name': 'img15', 'icon': 'assets/images/55252c1b3b727f44c9a342546c8dd2ba073ad928.jpg'},
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = (screenWidth / 120).floor();
    if (crossAxisCount < 2) crossAxisCount = 2;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Unused Files', style: TextStyle(color: Colors.black)),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'Unused Files and Apps',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(8),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                itemCount: 15,
                itemBuilder: (context, index) {
                  final app = apps[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selectedIndexes.contains(index)) {
                          selectedIndexes.remove(index);
                        } else {
                          selectedIndexes.add(index);
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selectedIndexes.contains(index)
                              ? Colors.blue
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              app['icon'],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                          if (selectedIndexes.contains(index))
                            const Icon(
                              Icons.check_circle,
                              color: Colors.blue,
                              size: 24,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedIndexes.isEmpty ? null : () {
                  // Implement the recovery action here
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Recover ${selectedIndexes.length} files',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
