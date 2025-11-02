import 'package:get/get.dart';
import '../models/appointment_model.dart';
import '../services/db_helper.dart';

class AppointmentController extends GetxController {
  var appointments = <AppointmentModel>[].obs;
  final DBHelper _db = DBHelper.instance;

  @override
  void onInit() {
    super.onInit();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    appointments.value = await _db.getAppointments();
  }

  Future<void> addAppointment(AppointmentModel appt) async {
    await _db.insertAppointment(appt);
    await loadAppointments();
  }

  Future<void> deleteAppointment(AppointmentModel appt) async {
    if (appt.id != null) {
      await _db.deleteAppointment(appt.id!);
      await loadAppointments();
    }
  }
}
