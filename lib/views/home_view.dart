import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petsy/routes/app_pages.dart';
import 'package:petsy/views/pet/add_pet_view.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/pet_controller.dart';
import '../../controllers/auth_controller.dart'; // <-- make sure this exists

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        break;
      case 1:
        Get.toNamed(Routes.BOOKING);
        break;
      case 2:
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
    final petC = Get.find<PetController>();
    final authC = Get.find<AuthController>(); // Get the auth controller

    petC.loadPets(); // Load pets from local sqflite

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,

      // ✅ Drawer implementation
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 6.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- User Info Section ---
              Row(
                children: [
                  CircleAvatar(
                    radius: 25.sp,
                    backgroundColor: Colors.teal.shade200,
                    child: const Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      authC.userName.value.isNotEmpty
                          ? authC.userName.value
                          : "User",
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              Divider(height: 6.h, color: Colors.grey.shade400),

              // --- Optional Menu Items ---
              ListTile(
                leading: const Icon(Icons.home, color: Colors.teal),
                title: const Text("Home"),
                onTap: () {
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.pets, color: Colors.teal),
                title: const Text("My Pets"),
                onTap: () {
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.forum, color: Colors.teal),
                title: const Text("Forum"),
                onTap: () {
                  Get.toNamed(Routes.FORUM);
                },
              ),
              const Spacer(),

              // --- Logout Button ---
              Padding(
                padding: EdgeInsets.only(bottom: 3.h),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      authC.signOut(); // Implement in your AuthController
                    },
                    icon: const Icon(Icons.logout, color: Colors.white),
                    label: const Text("Logout", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 1.8.h),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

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

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 200),
                  child: Text(
                    "My Pets",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Show all",
                    style: TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),

            // --- Pet list row ---
            Obx(() {
              final pets = petC.pets;
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var pet in pets)
                      Padding(
                        padding: EdgeInsets.only(right: 5.w),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 30.sp,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage: (pet.imagePath != null &&
                                      pet.imagePath!.isNotEmpty)
                                  ? FileImage(File(pet.imagePath!))
                                  : const AssetImage(
                                          "assets/images/profilePic_logo.png")
                                      as ImageProvider,
                            ),
                            SizedBox(height: 1.3.h),
                            Text(
                              pet.name,
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    GestureDetector(
                      onTap: () => Get.to(() => const AddPetView()),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 20.sp,
                            backgroundColor: Colors.orange,
                            child: const Icon(Icons.add, color: Colors.white),
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            "Add Pet",
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            SizedBox(height: 2.h),
            const Divider(thickness: 1, color: Colors.black),
            SizedBox(height: 2.h),

            Center(
              child: OutlinedButton(
                onPressed: () {
                  Get.snackbar(
                    'Pet Emergency',
                    'Emergency feature coming soon!',
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red, width: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(35),
                  ),
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 1.8.h),
                ),
                child: Text(
                  "PET EMERGENCY",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 22.sp,
                  ),
                ),
              ),
            ),

            SizedBox(height: 3.h),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              mainAxisSpacing: 3.h,
              crossAxisSpacing: 2.w,
              children: [
                _featureIcon("assets/images/vets.png", "Vets"),
                _featureIcon("assets/images/careTaker.png", "Care Takers"),
                _featureIcon("assets/images/restaurants.png", "Restaurants"),
                _featureIcon("assets/images/hotels.png", "Hotels"),
                _featureIcon("assets/images/shelters.png", "Shelters"),
                _featureIcon("assets/images/parks.png", "Parks"),
                _featureIcon("assets/images/petshops.png", "Pet Shop"),
                _featureIcon(
                    "assets/images/bussRegi.png", "Business Registration"),
              ],
            ),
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
          _navItem("homeNav", "homeNavDark", 0),
          _navItem("careNav", "careNavDark", 1),
          _navItem("searchNav", "searchNav", 2),
          _navItem("forumNav", "forumNavDark", 3),
          _navItem("scannerNav", "scannerNavDark", 4),
        ],
      ),
    );
  }

  BottomNavigationBarItem _navItem(
      String light, String dark, int index) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: SizedBox(
          height: 40,
          child: Image.asset(
            _selectedIndex == index
                ? "assets/images/$dark.png"
                : "assets/images/$light.png",
            height: 24,
          ),
        ),
      ),
      label: '',
    );
  }

  Widget _featureIcon(String assetPath, String label) {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          'Coming Soon',
          '$label feature will be added soon!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 22.sp,
            backgroundColor: Colors.white,
            child: Padding(
              padding: EdgeInsets.all(2.w),
              child: Image.asset(
                assetPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.error, color: Colors.red),
              ),
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            label,
            textAlign: TextAlign.center,
            style:
                TextStyle(fontSize: 11.5.sp, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
