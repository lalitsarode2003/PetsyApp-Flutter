import 'package:get/get.dart';
import '../models/pet_model.dart';
import '../services/db_helper.dart';
import 'auth_controller.dart';

class PetController extends GetxController {
  var pets = <Pet>[].obs;
  final DBHelper _db = DBHelper.instance;
  final AuthController _auth = Get.find();

  Future<void> loadPets() async {
    final ownerId = _auth.firebaseUser.value?.uid;
    pets.value = await _db.getPets(ownerId);
  }

  Future<void> addPet(Pet pet) async {
    pet.ownerId = _auth.firebaseUser.value?.uid;
    await _db.insertPet(pet);
    await loadPets();
  }
}
