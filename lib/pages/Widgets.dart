import 'package:flutter/material.dart';

class WidgetsPage extends StatefulWidget {
  @override
  _WidgetsPageState createState() => _WidgetsPageState();
}

class _WidgetsPageState extends State<WidgetsPage> {
  int selectedTab = 0;
  int selectedColor = 1;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Widgets',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: screenWidth * 0.05),
        ),
        centerTitle: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              SizedBox(height: screenHeight * 0.01),
              _buildTabs(screenWidth),
              SizedBox(height: screenHeight * 0.02),
              Expanded(child: _buildWidgetPreview(screenWidth, screenHeight)),
              SizedBox(height: screenHeight * 0.01),
              _buildColorSelector(screenWidth),
              SizedBox(height: screenHeight * 0.03),
              _buildSetWidgetButton(screenWidth),
              SizedBox(height: screenHeight * 0.02),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabs(double screenWidth) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFE4EAFF),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTabButton('Battery', 0, screenWidth),
          SizedBox(width: screenWidth * 0.02),
          _buildTabButton('Storage', 1, screenWidth),
          SizedBox(width: screenWidth * 0.02),
          _buildTabButton('Both', 2, screenWidth),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index, double screenWidth) {
    bool isSelected = selectedTab == index;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Color(0xFF4F83E9) : Colors.transparent,
        foregroundColor: isSelected ? Colors.white : Colors.black,
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: 8),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Text(title, style: TextStyle(fontSize: screenWidth * 0.035)),
    );
  }

  Widget _buildWidgetPreview(double screenWidth, double screenHeight) {
    if (selectedTab == 0) {
      return _buildSingleWidget(isBattery: true, screenWidth: screenWidth);
    } else if (selectedTab == 1) {
      return _buildSingleWidget(isBattery: false, screenWidth: screenWidth);
    } else {
      return _buildBothWidgets(screenWidth, screenHeight);
    }
  }

  Widget _buildSingleWidget({required bool isBattery, required double screenWidth}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Image.asset(
                'assets/images/Rectangle 18583.png',
                width: screenWidth * 0.6,
                fit: BoxFit.contain,
              ),
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isBattery ? 'Battery' : 'Storage',
                      style: TextStyle(fontSize: screenWidth * 0.035, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      '76% used',
                      style: TextStyle(fontSize: screenWidth * 0.03, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: screenWidth * 0.18,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset('assets/images/Ellipse 257.png', width: screenWidth * 0.25),
                    Image.asset('assets/images/Ellipse 258.png', width: screenWidth * 0.20),
                    Image.asset('assets/images/Ellipse 259.png', width: screenWidth * 0.12),
                    Image.asset(
                      isBattery ? 'assets/images/bolt.png' : 'assets/images/cloud-storage.png',
                      width: screenWidth * 0.06,
                      height: screenWidth * 0.06,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.05),
          _buildIndicator(screenWidth),
        ],
      ),
    );
  }

  Widget _buildBothWidgets(double screenWidth, double screenHeight) {
    return Center(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              'assets/images/Rectangle 18583.png',
              width: screenWidth * 0.8,
              height: screenHeight * 0.55,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: screenHeight * 0.08,
            left: screenWidth * 0.2,
            right: screenWidth * 0.2,
            child: Column(
              children: [
                _buildLabelRow('Battery', '76% used', screenWidth),
                SizedBox(height: screenHeight * 0.01),
                _buildEllipseWithIcon('assets/images/bolt.png', screenWidth),
                SizedBox(height: screenHeight * 0.05),
                _buildLabelRow('Storage', '76% used', screenWidth),
                SizedBox(height: screenHeight * 0.01),
                _buildEllipseWithIcon('assets/images/cloud-storage.png', screenWidth),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabelRow(String label, String usage, double screenWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: screenWidth * 0.035, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(usage,
            style: TextStyle(fontSize: screenWidth * 0.03, fontWeight: FontWeight.normal, color: Colors.white)),
      ],
    );
  }

  Widget _buildEllipseWithIcon(String iconPath, double screenWidth) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset('assets/images/Ellipse 257.png', width: screenWidth * 0.3),
        Image.asset('assets/images/Ellipse 258.png', width: screenWidth * 0.24),
        Image.asset('assets/images/Ellipse 259.png', width: screenWidth * 0.14),
        Image.asset(
          iconPath,
          width: screenWidth * 0.08,
          height: screenWidth * 0.08,
        ),
      ],
    );
  }

  Widget _buildIndicator(double screenWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: screenWidth * 0.08,
          height: 4,
          decoration: BoxDecoration(
            color: Color(0xFF4F83E9),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: screenWidth * 0.02),
        Container(
          width: screenWidth * 0.025,
          height: screenWidth * 0.025,
          decoration: BoxDecoration(
            color: Colors.grey,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _buildColorSelector(double screenWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _imageDotWithIcon('assets/images/Ellipse 265.png', 0, 'assets/images/blue-circle.png', screenWidth),
        SizedBox(width: screenWidth * 0.05),
        _imageDotWithIcon('assets/images/Ellipse 265.png', 1, 'assets/images/black circle.png', screenWidth),
        SizedBox(width: screenWidth * 0.05),
        _imageDotWithIcon('assets/images/Ellipse 265.png', 2, 'assets/images/white-circle.png', screenWidth),
      ],
    );
  }

  Widget _imageDotWithIcon(String backgroundPath, int index, String iconPath, double screenWidth) {
    bool isSelected = selectedColor == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = index;
        });
      },
      child: Container(
        width: isSelected ? screenWidth * 0.15 : screenWidth * 0.13,
        height: isSelected ? screenWidth * 0.15 : screenWidth * 0.13,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Color(0xFF4F83E9), width: 4) : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipOval(
              child: Image.asset(backgroundPath, fit: BoxFit.cover),
            ),
            Image.asset(
              iconPath,
              width: screenWidth * 0.08,
              height: screenWidth * 0.08,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSetWidgetButton(double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
      child: SizedBox(
        width: double.infinity,
        height: screenWidth * 0.13,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF4F83E9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {},
          child: Text(
            'Set Widget',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: screenWidth * 0.045),
          ),
        ),
      ),
    );
  }
}
