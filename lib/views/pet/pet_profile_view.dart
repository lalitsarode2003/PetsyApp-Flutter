import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/pet_controller.dart';

class PetProfileView extends StatelessWidget {
  final int petId;
  
  const PetProfileView({super.key, required this.petId});

  @override
  Widget build(BuildContext context) {
    final petC = Get.find<PetController>();
    final pet = petC.pets.firstWhere((p) => p.id == petId);

    return Scaffold(
      appBar: AppBar(title: Text(pet.name)),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Species: ${pet.species}', style: TextStyle(fontSize: 12.sp)),
            SizedBox(height: 1.h),
            Text('Breed: ${pet.breed}', style: TextStyle(fontSize: 12.sp)),
            SizedBox(height: 1.h),
            Text('Gender: ${pet.gender}', style: TextStyle(fontSize: 12.sp)),
            SizedBox(height: 1.h),
            Text('Birthday: ${pet.birthday != null ? pet.birthday!.toLocal().toIso8601String().split('T').first : 'Unknown'}', style: TextStyle(fontSize: 12.sp)),
          ],
        ),
      ),
    );
  }
}
