import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/pet_controller.dart';
import '../controllers/appointment_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());
    Get.put(PetController());
    Get.put(AppointmentController());
  }
}
