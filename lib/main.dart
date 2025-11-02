import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petsy/controllers/appointment_controller.dart';
import 'package:petsy/controllers/pet_controller.dart';
import 'package:petsy/services/db_helper.dart';
import 'package:sizer/sizer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'controllers/auth_controller.dart';
import 'routes/app_pages.dart';
import 'firebase_options.dart'; 

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase before using it
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Now Firebase is ready, we can safely put AuthController
  await DBHelper.instance.init();
  Get.put(AuthController());
  Get.put(AppointmentController());
  Get.put(PetController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Petsy',
          initialRoute: Routes.SPLASH,
          getPages: AppPages.pages,
        );
      },
    );
  }
}
