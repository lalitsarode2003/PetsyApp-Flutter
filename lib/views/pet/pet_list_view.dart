import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/pet_controller.dart';
import 'pet_profile_view.dart';

class PetListView extends StatelessWidget {
  final petC = Get.find<PetController>();

  PetListView({super.key}) {
    petC.loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (petC.pets.isEmpty) {
        return Center(
          child: Text('No pets added yet.', style: TextStyle(fontSize: 12.sp)),
        );
      }

      return ListView.builder(
        itemCount: petC.pets.length,
        itemBuilder: (context, index) {
          final pet = petC.pets[index];
          return ListTile(
            leading: const Icon(Icons.pets),
            title: Text(pet.name),
            subtitle: Text('${pet.species} • ${pet.breed}'),
            onTap: () {
              Get.to(() => PetProfileView(petId: pet.id!));
            },
          );
        },
      );
    });
  }
}
