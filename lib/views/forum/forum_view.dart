import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../routes/app_pages.dart';

class ForumView extends StatefulWidget {
  const ForumView({super.key});

  @override
  State<ForumView> createState() => _ForumViewState();
}

class _ForumViewState extends State<ForumView> {
  int _selectedIndex = 3;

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
            SizedBox(width: 3.w),
            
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

      // --- BODY ---
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text(
                    "Forum",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                SizedBox(width: 48.5.w),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Show all",
                    style: TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                    ),
                  ),
                ),
              ],
            ),
              
            SizedBox(height: 2.h),

            // --- Icon Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _iconCard("assets/images/topics.png", "Discover Topics"),
                _iconCard("assets/images/petNews.png", "Pet News"),
                _iconCard("assets/images/yourTopics.png", "Your Topics"),
                _iconCard("assets/images/addTopic.png", "Add Topic"),
              ],
            ),

            SizedBox(height: 2.h),
            Text(
              "Trending Topic",
              style: TextStyle(
                fontSize: 23.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 1.h),

            _horizontalScrollSection(),

            SizedBox(height: 2.h),
            Text(
              "Trending News",
              style: TextStyle(
                fontSize: 23.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 1.h),
            _horizontalScrollSection(),
            SizedBox(height: 2.h),
          ],
        ),
      ),

      // --- Bottom Navigation ---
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

  // --- Icon Card (Top Row) ---
  Widget _iconCard(String imagePath, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26.5.sp,
          backgroundColor: Colors.white,
          child: Padding(
          padding: EdgeInsets.all(2.w),
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
            //color: Colors.white, // optional – remove if you want original colors
          ),
        ),
        ),
        SizedBox(height: 1.h),
        SizedBox(
          width: 20.w,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  // --- Horizontal Card Section ---
  Widget _horizontalScrollSection() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(vertical: 2.h),
    decoration: BoxDecoration(
      color: const Color(0xFFFFCC99),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 3.w),
      child: Row(
        children: List.generate(7,
          (index) => Padding(
            padding: EdgeInsets.only(right: 3.w),
            child: Container(
              width: 70.w,
              decoration: BoxDecoration(
                color: Color(0xFF009D9D), 
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.orange,
                  width: 3,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(2.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //SizedBox(height: 1.h),
                    // --- Title on top ---
                    Text(
                      '"Meow" the flat cat',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 15.sp,
                      ),
                    ),
                    // SizedBox(height: 1.h),

                    // --- Row: Image + Details ---
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          //borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            "assets/images/catImage.png",
                            width: 25.w,
                            height: 13.h,
                            //fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 3.w),

                        // --- Fake text lines ---
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 1.5.h),
                              Container(
                                height: 1.2.h,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                              SizedBox(height: 1.h),
                              Container(
                                height: 1.2.h,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                              SizedBox(height: 1.h),
                              Container(
                                height: 1.2.h,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                              SizedBox(height: 1.h),
                              Container(
                                height: 1.2.h,
                                width: 20.w,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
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
