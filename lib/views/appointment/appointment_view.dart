import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:petsy/routes/app_pages.dart'; // ✅ For navigation routes

class BookAppointmentSelectionView extends StatefulWidget {
  const BookAppointmentSelectionView({super.key});

  @override
  State<BookAppointmentSelectionView> createState() =>
      _BookAppointmentSelectionViewState();
}

class _BookAppointmentSelectionViewState
    extends State<BookAppointmentSelectionView> {
  int _selectedIndex = 1; // same as BookingView default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 🧭 App Bar with custom back button image
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Image.asset(
            "assets/images/backArrow.png", // 🖼️ your back arrow image
            height: 25,
          ),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: Colors.black, size: 35,),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
      ),

      // 🧱 Body Section
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading text
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(
                "Book an Appointment",
                style: TextStyle(
                  fontSize: 23.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 3.h),

            // Subheading lines
            Padding(
              padding: const EdgeInsets.only(right: 30, left: 45.0),
              child: Text(
                "WHAT WOULD YOU LIKE TO",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.black45,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 30, left: 30.0),
              child: Text(
                "BOOK AN APPOINTMENT FOR?",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.black45,
                ),
              ),
            ),
            SizedBox(height: 3.h),

            // 🖼️ Image Buttons List
            Expanded(
              child: ListView(
                children: [
                  _buildImageButton(
                    imagePath: "assets/images/veternaryApt.png",
                    onTap: () => Get.back(result: "Veterinaries"),
                  ),
                  _buildImageButton(
                    imagePath: "assets/images/careTakerApt.png",
                    onTap: () => Get.back(result: "Care Takers"),
                  ),
                  _buildImageButton(
                    imagePath: "assets/images/restaurantsApt.png",
                    onTap: () => Get.back(result: "Restaurants"),
                  ),
                  _buildImageButton(
                    imagePath: "assets/images/hotelsApt.png",
                    onTap: () => Get.back(result: "Hotels"),
                  ),
                ],
              ),
            ),

            SizedBox(height: 2.h),
          ],
        ),
      ),

      // 🧭 Bottom Navigation Bar (same as BookingView)
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFE5E5E5),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          _navItem("homeNavDark.png", "homeNav.png", 0),
          _navItem("careNavDark.png", "careNav.png", 1),
          _navItem("searchNav.png", "searchNav.png", 2),
          _navItem("forumNavDark.png", "forumNav.png", 3),
          _navItem("scannerNavDark.png", "scannerNav.png", 4),
        ],
      ),
    );
  }

  // 🧩 Image Button Widget
  Widget _buildImageButton({
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 2.5.h),
        height: 9.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.fill, // ✅ Image fits entire container
          ),
        ),
      ),
    );
  }

  // 🧭 Bottom Nav Helper
  BottomNavigationBarItem _navItem(String active, String inactive, int index) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: SizedBox(
          height: 40,
          child: Image.asset(
            _selectedIndex == index
                ? "assets/images/$active"
                : "assets/images/$inactive",
            height: 24,
          ),
        ),
      ),
      label: '',
    );
  }

  // 🧭 Bottom Nav Tap Handler
  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        Get.offAllNamed(Routes.HOME);
        break;
      case 1:
        Get.offAllNamed(Routes.BOOKING);
        break;
      case 3:
        Get.toNamed(Routes.FORUM);
        break;
      case 4:
        Get.toNamed(Routes.SCANNER);
        break;
    }
  }
}
