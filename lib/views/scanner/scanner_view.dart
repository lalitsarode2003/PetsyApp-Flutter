import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../routes/app_pages.dart';

class ScannerView extends StatefulWidget {
  const ScannerView({super.key});
  

  @override
  State<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<ScannerView> {
  int _selectedIndex = 4;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Get.offAllNamed(Routes.HOME);
        break;
      case 1:
        Get.toNamed(Routes.BOOKING);
        break;
      case 2:
        // Example: Search page
        break;
      case 3:
        Get.toNamed(Routes.FORUM);
        break;
      case 4:
        Get.toNamed(Routes.SCANNER);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      
      backgroundColor: Colors.white,

      // --- App Bar ---
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade300,
              child: const Icon(Icons.person, color: Colors.white),
            ),
            //SizedBox(width: 3.w),
           
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: Colors.black, size: 35),
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
        ],
      ),

      // --- Body ---
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 8.w,),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
                padding: const EdgeInsets.only(right: 235),
                child: Text(
                "Scanner",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
                            ),
              ),
            SizedBox(height: 3.h),

            // --- NFC Icon or Image ---
            Center(
              child: Image.asset(
                "assets/images/scanner.png",
                height: 18.h,
              ),
            ),

            SizedBox(height: 3.h),

            // --- Title / Description ---
            Text(
              "Discover your pet or lost pet details by scanning their microchips with Petsy.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 20.sp,
                height: 1.5,
              ),
            ),

            SizedBox(height: 3.h),

            // --- Barcode Placeholder ---
            Column(
              children: [
                Container(
                  height: 1.h,
                  width: 60.w,
                  color: Colors.black,
                ),
                SizedBox(height: 0.8.h),
                Container(
                  height: 1.2.h,
                  width: 40.w,
                  color: Colors.black,
                ),
                SizedBox(height: 0.8.h),
                Container(
                  height: 1.h,
                  width: 65.w,
                  color: Colors.black,
                ),
                SizedBox(height: 0.8.h),
                Container(
                  height: 0.9.h,
                  width: 50.w,
                  color: Colors.black,
                ),
              ],
            ),

            SizedBox(height: 2.h),

            Text(
              "Details about where the microchips are located usually...",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 18.sp,
              ),
            ),

            SizedBox(height: 4.h),

            // --- Buttons ---
            _roundedButton("Scan Now", Colors.teal, Colors.white, () {
              Get.snackbar(
                "Scanning...",
                "Searching for nearby microchips",
                backgroundColor: Colors.teal,
                colorText: Colors.white,
              );
            }),
            SizedBox(height: 2.h),
            _roundedButton("Scan History", Colors.teal, Colors.white, () {
              Get.snackbar(
                "Scan History",
                "Feature coming soon!",
                backgroundColor: Colors.teal,
                colorText: Colors.white,
              );
            }),
          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFE5E5E5),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: _bottomNavIcon(
              index: 0,
              selectedIcon: "assets/images/homeNavDark.png",
              unselectedIcon: "assets/images/homeNav.png",
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _bottomNavIcon(
              index: 1,
              selectedIcon: "assets/images/careNavDark.png",
              unselectedIcon: "assets/images/careNav.png",
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _bottomNavIcon(
              index: 2,
              selectedIcon: "assets/images/searchNav.png",
              unselectedIcon: "assets/images/searchNav.png",
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _bottomNavIcon(
              index: 3,
              selectedIcon: "assets/images/forumNavDark.png",
              unselectedIcon: "assets/images/forumNav.png",
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _bottomNavIcon(
              index: 4,
              selectedIcon: "assets/images/scannerNavDark.png",
              unselectedIcon: "assets/images/scannerNav.png",
            ),
            label: '',
          ),
        ],
      ),
    );
  }

  // --- Button Widget ---
  Widget _roundedButton(
      String text, Color bgColor, Color textColor, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: EdgeInsets.symmetric(vertical: 1.h),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
      ),
    );
  }

  // --- Bottom Nav Icon Widget ---
  Widget _bottomNavIcon({
    required int index,
    required String selectedIcon,
    required String unselectedIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: SizedBox(
        height: 40,
        child: Image.asset(
          _selectedIndex == index ? selectedIcon : unselectedIcon,
          height: 24,
        ),
      ),
    );
  }
}
