import 'package:get/get.dart';
import 'package:petsy/views/appointment/appointment_view.dart';
import 'package:petsy/views/forum/forum_view.dart';
import 'package:petsy/views/scanner/scanner_view.dart';
import '../views/splash_view.dart';
import '../views/auth/sign_in_view.dart';
import '../views/home_view.dart';
import '../views/pet/add_pet_view.dart';
import '../views/pet/pet_profile_view.dart';
import '../views/appointment/booking_view.dart';
import '../views/agenda/agenda_view.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.SPLASH, page: () => const SplashView()),
    GetPage(name: Routes.SIGN_IN, page: () => SignInView()),
    GetPage(name: Routes.HOME, page: () => const HomeView()),
    GetPage(name: Routes.ADD_PET, page: () => const AddPetView()),
    GetPage(name: Routes.PET_PROFILE, page: () => PetProfileView(petId: Get.arguments as int),),
    GetPage(name: Routes.BOOKING, page: () => const BookingView()),
    GetPage(name: Routes.AGENDA, page: () => const AgendaView()),
    GetPage(name: Routes.FORUM, page: () => const ForumView()),
    GetPage(name: Routes.SCANNER, page: () => const ScannerView()),
    GetPage(name: Routes.BOOK_APPOINTMENT_SELECTION, page: () => const BookAppointmentSelectionView(),),
  ];
}
