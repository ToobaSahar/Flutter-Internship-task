import 'package:flutter/material.dart';
import 'Compress3.dart';

class CompressorPage extends StatefulWidget {
  final Map<String, String> video;

  const CompressorPage({required this.video, Key? key}) : super(key: key);

  @override
  _ImageCompressorPageState createState() => _ImageCompressorPageState();
}

class _ImageCompressorPageState extends State<CompressorPage> {
  double _imageSize = 17.18;
  double _sliderValue = 50;

  void _compressImage() {
    setState(() {
      _imageSize = (_imageSize - (_sliderValue / 100) * 5).clamp(0, 17.18);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size
    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compressor', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Video Preview with Play Button
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      widget.video['image'] ?? '',
                      height: screenSize.height * 0.35, // Scales the image based on screen height
                      width: screenSize.width * 0.8, // Scales the image based on screen width
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Icon(
                    Icons.play_circle_fill,
                    size: 60,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Video Size Display
            Center(
              child: Text(
                'Video Size: ${_imageSize.toStringAsFixed(2)} KB',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 35),

            // Adjust size slider label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Adjust size',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Text(
                  '${_sliderValue.toStringAsFixed(0)}%',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),

            // Slider
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 9.0,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7.0), // Keeps thumb size fixed
                activeTrackColor: Color(0xFF4F83E9),
                thumbColor: Color(0xFF4F83E9), // Set the thumb color to blue
                overlayColor: Color(0xFF4F83E9).withOpacity(0.2), // Optional: adjust the overlay color when the thumb is pressed
                inactiveTrackColor: Color(0xFFABDDFA),
                valueIndicatorColor: const Color(0xFF4F83E9),

                valueIndicatorTextStyle: const TextStyle(
                  color: Colors.white, // Text inside the blue bubble
                ),
              ),
              child: Slider(
                value: _sliderValue,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${_sliderValue.round()}%',
                onChanged: (value) {
                  setState(() {
                    _sliderValue = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 30),

            // Compress Button
            SizedBox(
              width: screenSize.width * 0.9, // Make button width responsive
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CompressedPage(video: widget.video),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F83E9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text(
                  'Compress Video',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
