import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/appointment_controller.dart';
import '../../routes/app_pages.dart';

class AgendaView extends StatefulWidget {
  const AgendaView({super.key});

  @override
  State<AgendaView> createState() => _AgendaViewState();
}

class _AgendaViewState extends State<AgendaView> {
  DateTime _selectedDate = DateTime.now();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 1; // Index for bottom nav (Agenda = Booking slot)

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        Get.offAllNamed(Routes.HOME);
        break;
      case 1:
        Get.offAllNamed(Routes.BOOKING); // Agenda related
        break;
      case 2:
        // Example: Search
        break;
      case 3:
        Get.offAllNamed(Routes.FORUM);
        break;
      case 4:
        Get.offAllNamed(Routes.SCANNER);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final apptC = Get.find<AppointmentController>();
    apptC.loadAppointments();

    final tealColor = const Color(0xFF00A8A8);
    final peachColor = const Color(0xFFF4B183);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,

      // --- App Bar ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: Colors.black, size: 35),
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          ),
        ],
      ),

      // --- Body ---
      body: Obx(() {
        // Filter appointments by selected day
        final dayAppointments = apptC.appointments.where(
          (a) =>
              a.dateTime.year == _selectedDate.year &&
              a.dateTime.month == _selectedDate.month &&
              a.dateTime.day == _selectedDate.day,
        );

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 255),
                child: Text(
                  "Agenda",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 1.5.h),

              // 🧾 Agenda Box
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: peachColor,
                    borderRadius: BorderRadius.circular(45),
                    border: Border.all(color: tealColor, width: 2),
                  ),
                  child: Column(
                    children: [
                      // 🟩 Top container (header with date)
                      Container(
                        decoration: BoxDecoration(
                          color: tealColor,
                          borderRadius: BorderRadius.circular(45),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 1.2.h,
                          horizontal: 6.w,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_left,
                                  color: Colors.white, size: 30),
                              onPressed: () {
                                setState(() => _selectedDate =
                                    _selectedDate.subtract(
                                        const Duration(days: 1)));
                              },
                            ),
                            Text(
                              DateFormat('EEEE, d MMM').format(_selectedDate),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.sp,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.arrow_right,
                                  color: Colors.white, size: 30),
                              onPressed: () {
                                setState(() => _selectedDate =
                                    _selectedDate.add(
                                        const Duration(days: 1)));
                              },
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 2.h),

                      // 🧾 Appointment list
                      Expanded(
                        child: dayAppointments.isEmpty
                            ? Center(
                                child: Text(
                                  "No appointments for today.",
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: dayAppointments.length,
                                itemBuilder: (context, index) {
                                  final appt =
                                      dayAppointments.elementAt(index);
                                  return Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 1.5.h),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // 🕒 Time text
                                        SizedBox(
                                          width: 14.w,
                                          child: Text(
                                            DateFormat('HH:mm')
                                                .format(appt.dateTime),
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 11.sp,
                                            ),
                                          ),
                                        ),

                                        // Vertical line
                                        Container(
                                          width: 2,
                                          height: 6.h,
                                          color: tealColor,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 3.w),
                                        ),

                                        // Appointment title
                                        Expanded(
                                          child: Text(
                                            appt.title,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              // ➕ Add More Button
              SizedBox(
                width: double.infinity,
                height: 6.h,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed('/booking');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tealColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Add more',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),

      // --- Bottom Navigation Bar (same as ScannerView) ---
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
