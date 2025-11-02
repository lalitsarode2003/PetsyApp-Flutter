import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:petsy/routes/app_pages.dart';
import '../../controllers/appointment_controller.dart';
import '../../controllers/pet_controller.dart';
import '../../models/appointment_model.dart';

class BookingView extends StatefulWidget {
  const BookingView({super.key});

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  final apptC = Get.find<AppointmentController>();
  final petC = Get.find<PetController>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  int? selectedPetId;
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final Color tealColor = const Color(0xFF00A8A8);
    final Color orangeColor = const Color(0xFFF48C3A);
    final Color lightGray = const Color(0xFFE6E7E8);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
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

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Care",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),

             
              // ===== Calendar =====
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: tealColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                        bottomRight:Radius.circular(20)
                      ),
                    ),
                    //padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        TableCalendar(
                          focusedDay: _focusedDay,
                          firstDay: DateTime.utc(2020, 1, 1),
                          lastDay: DateTime.utc(2035, 12, 31),
                          rowHeight: 40,
                          headerStyle: const HeaderStyle(
                            titleCentered: true,
                            formatButtonVisible: false,
                            titleTextStyle: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            leftChevronIcon: Icon(
                              Icons.chevron_left,
                              color: Colors.white,
                              size: 30,
                            ),
                            rightChevronIcon: Icon(
                              Icons.chevron_right,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          // daysOfWeekStyle: const DaysOfWeekStyle(
                          //   weekdayStyle: TextStyle(
                          //     color: Colors.white,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          //   weekendStyle: TextStyle(
                          //     color: Colors.white,
                          //     fontWeight: FontWeight.bold,
                          //   ),
                          // ),
                          calendarStyle: CalendarStyle(
                            defaultDecoration: BoxDecoration(
                              color: const Color(0xFF00A8A8),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            weekendDecoration: BoxDecoration(
                              color: const Color(0xFF00A8A8),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            outsideDecoration: const BoxDecoration(
                              color: Colors.transparent,
                            ),
                            todayDecoration: BoxDecoration(
                              border: Border.all(color: Colors.white, width: 2),
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            selectedDecoration: BoxDecoration(
                              color: orangeColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            selectedTextStyle: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          selectedDayPredicate:
                              (day) => isSameDay(_selectedDay, day),
                          onDaySelected: (selectedDay, focusedDay) {
                            setState(() {
                              _selectedDay = selectedDay;
                              _focusedDay = focusedDay;
                            });
                          },
                          calendarBuilders: CalendarBuilders(
                            defaultBuilder: (context, date, _) {
                              final hasAppt = apptC.appointments.any(
                                (appt) =>
                                    appt.dateTime.year == date.year &&
                                    appt.dateTime.month == date.month &&
                                    appt.dateTime.day == date.day,
                              );
                              if (hasAppt) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: orangeColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                );
                              }
                              return Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF00A8A8),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${date.day}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 2.h,),
                        Container(
                          width: 400,
                          decoration: BoxDecoration(
                            color: Color(0xFFF4B183),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 📅 Date and weekday
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat(
                                      'd MMM',
                                    ).format(_selectedDay ?? DateTime.now()),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    DateFormat(
                                      'EEE',
                                    ).format(_selectedDay ?? DateTime.now()),
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 10),
                  
                              // 🗒️ Appointments list (two lines max)
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ...apptC.appointments
                                        .where(
                                          (appt) => isSameDay(
                                            appt.dateTime,
                                            _selectedDay ?? DateTime.now(),
                                          ),
                                        )
                                        .take(2)
                                        .map(
                                          (appt) => Text(
                                            "- ${appt.title}",
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                  ],
                                ),
                              ),
                  
                              // 🔽 Floating circular button with badge
                              Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: tealColor,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    padding: const EdgeInsets.all(6),
                                    child: const Icon(
                                      Icons.arrow_drop_down,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Positioned(
                                    right: 2,
                                    top: 2,
                                    child: Container(
                                      width: 14,
                                      height: 14,
                                      decoration: const BoxDecoration(
                                        color: Colors.orange,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${apptC.appointments.length}',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 8,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // ===== Appointments =====
              _appointmentsList(),

              const SizedBox(height: 6),

              // ===== Pet Selection =====
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: lightGray,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 3,
                ),
                child: Obx(() {
                  return DropdownButton<int>(
                    isExpanded: true,
                    hint: const Text("Select Pet"),
                    value: selectedPetId,
                    underline: const SizedBox(),
                    items:
                        petC.pets
                            .map(
                              (p) => DropdownMenuItem(
                                value: p.id,
                                child: Text(p.name),
                              ),
                            )
                            .toList(),
                    onChanged: (v) => setState(() => selectedPetId = v),
                  );
                }),
              ),

              const SizedBox(height: 20),

              // ===== Book Appointment Button =====
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: tealColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 14,
                  ),
                ),
                onPressed: _bookAppointmentFlow,
                child: const Text(
                  "Book an Appointment",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // ===== Description Text =====
              Text(
                "Book an appointment for your pet with vets or vaccination centres.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),

              const SizedBox(height: 15),

              // ===== Reminder Button =====
              GestureDetector(
                onTap: () {
                  // 🟢 Navigate to AgendaView
                  Get.toNamed(
                    Routes.AGENDA,
                    arguments: {'selectedDate': _selectedDay ?? DateTime.now()},
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: orangeColor, width: 5),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Add a reminder",
                        style: TextStyle(
                          color: orangeColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "For ${DateFormat('EEEE, d MMM yyyy').format(_selectedDay ?? DateTime.now())}",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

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

  // ---------- Helper Widgets ----------

  Widget _dayBox(DateTime date, Color bg, Color textColor) {
    return Container(
      width: 39,
      height: 35,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        '${date.day}',
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _appointmentsList() {
    return Obx(() {
      final appointments = apptC.appointments;
      if (appointments.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "No appointments booked yet.",
            style: TextStyle(color: Colors.grey),
          ),
        );
      }

      final selectedDate = _selectedDay ?? DateTime.now();
      final dayAppointments =
          appointments.where((appt) {
            return appt.dateTime.year == selectedDate.year &&
                appt.dateTime.month == selectedDate.month &&
                appt.dateTime.day == selectedDate.day;
          }).toList();

      if (dayAppointments.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "No appointments for this day.",
            style: TextStyle(color: Colors.grey),
          ),
        );
      }

      return Container(
        margin: const EdgeInsets.only(top: 15),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Booked Appointments",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 10),
            ...dayAppointments.map((appt) {
              final pet = petC.pets.firstWhereOrNull((p) => p.id == appt.petId);
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.pets, color: Colors.teal),
                  title: Text(appt.title),
                  subtitle: Text(
                    "${DateFormat('d MMM yyyy').format(appt.dateTime)} • ${pet?.name ?? 'Unknown Pet'}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => apptC.deleteAppointment(appt),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      );
    });
  }

  Future<void> _bookAppointmentFlow() async {
    if (selectedPetId == null) {
      Get.snackbar(
        "Missing Info",
        "Please select a pet first.",
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Navigate to appointment selection screen
    final selectedTitle = await Get.toNamed(Routes.BOOK_APPOINTMENT_SELECTION);
    if (selectedTitle == null) return;

    final selectedDate = _selectedDay ?? DateTime.now();
    final appt = AppointmentModel(
      petId: selectedPetId!,
      title: selectedTitle,
      dateTime: selectedDate,
    );

    await apptC.addAppointment(appt);

    Get.snackbar(
      "Booked Successfully",
      "Your appointment has been saved!",
      backgroundColor: Colors.teal,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        Get.offAllNamed(Routes.HOME);
        break;
      case 3:
        Get.toNamed(Routes.FORUM);
        break;
      case 4:
        Get.toNamed(Routes.SCANNER);
        break;
    }
  }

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
}
