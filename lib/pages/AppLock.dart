import 'package:flutter/material.dart';

class AppLockPage extends StatefulWidget {
  @override
  _AppLockPageState createState() => _AppLockPageState();
}

class _AppLockPageState extends State<AppLockPage> {
  bool isLockedTabSelected = true;

  List<AppItem> apps = [
    AppItem(name: 'Chrome', iconPath: 'assets/images/chrome.png', isLocked: true),
    AppItem(name: 'Facebook', iconPath: 'assets/images/facebook.png', isLocked: true),
    AppItem(name: 'Instagram', iconPath: 'assets/images/instagram.png', isLocked: true),
    AppItem(name: 'Skype', iconPath: 'assets/images/skype.png', isLocked: true),
    AppItem(name: 'Whatsapp', iconPath: 'assets/images/whatsapp.png', isLocked: true),
    AppItem(name: 'Youtube', iconPath: 'assets/images/youtube.png', isLocked: true),
    AppItem(name: 'Snapchat', iconPath: 'assets/images/snapchat.png', isLocked: false),
    AppItem(name: 'Tiktok', iconPath: 'assets/images/tiktok.png', isLocked: false),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'App Lock',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
            child: Row(
              children: [
                buildTabButton('Locked', true, screenWidth),
                SizedBox(width: screenWidth * 0.02),
                buildTabButton('Unlocked', false, screenWidth),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                final offsetAnimation = Tween<Offset>(
                  begin: Offset(isLockedTabSelected ? 1.0 : -1.0, 0),
                  end: Offset.zero,
                ).animate(animation);
                return SlideTransition(position: offsetAnimation, child: child);
              },
              child: buildAppList(isLockedTabSelected, key: ValueKey<bool>(isLockedTabSelected), screenWidth: screenWidth),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabButton(String title, bool isLockedButton, double screenWidth) {
    bool isSelected = isLockedTabSelected == isLockedButton;
    return GestureDetector(
      onTap: () {
        if (isLockedTabSelected != isLockedButton) {
          setState(() {
            isLockedTabSelected = isLockedButton;
          });
        }
      },
      child: Container(
        width: screenWidth * 0.3,
        height: 45,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0Xff4F83E9) : const Color(0xFFE9E9E9),
          borderRadius: BorderRadius.circular(25),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.04 + 2, // Adjust text size slightly based on screen
          ),
        ),
      ),
    );
  }

  Widget buildAppList(bool showLockedApps, {required Key key, required double screenWidth}) {
    List<AppItem> filteredApps = apps.where((app) => app.isLocked == showLockedApps).toList();

    return ListView.builder(
      key: key,
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: 12),
      itemCount: filteredApps.length,
      itemBuilder: (context, index) {
        final app = filteredApps[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 8), // Reduced spacing
          decoration: BoxDecoration(
            color: const Color(0xFFE4EAFF),
            borderRadius: BorderRadius.circular(10), // Slightly smaller radius
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.035,
              vertical: 4, // Reduced vertical padding
            ),
            leading: Image.asset(
              app.iconPath,
              width: screenWidth * 0.08, // Reduced width
              height: screenWidth * 0.08, // Reduced height
              fit: BoxFit.contain,
            ),
            title: Text(
              app.name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: screenWidth * 0.04, // Slightly reduced font size
              ),
            ),
            trailing: showLockedApps
                ? Image.asset(
              'assets/images/locked.png',
              width: screenWidth * 0.05, // Smaller lock icon
              height: screenWidth * 0.05,
            )
                : null,
            onTap: () {
              setState(() {
                app.isLocked = !app.isLocked;
              });
            },
          ),
        );
      },
    );
  }

}

class AppItem {
  String name;
  String iconPath;
  bool isLocked;

  AppItem({required this.name, required this.iconPath, required this.isLocked});
}
