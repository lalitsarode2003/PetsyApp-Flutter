import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';
import '../../controllers/pet_controller.dart';
import '../../models/pet_model.dart';

class AddPetView extends StatefulWidget {
  const AddPetView({super.key});

  @override
  State<AddPetView> createState() => _AddPetViewState();
}

class _AddPetViewState extends State<AddPetView> {
  final petC = Get.find<PetController>();
  final nameC = TextEditingController();
  final dateC = TextEditingController();

  String? selectedSpecies;
  String? selectedBreed;
  String? selectedGender;
  DateTime? selectedDate;
  String? _imagePath;

  final List<String> speciesList = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Fish', 'Other'];
  final List<String> dogBreeds = ['Labrador', 'Pug', 'Bulldog', 'German Shepherd'];
  final List<String> catBreeds = ['Persian', 'Siamese', 'Bengal', 'Maine Coon'];
  final List<String> genders = ['Male', 'Female'];

  List<String> getBreeds() {
    if (selectedSpecies == 'Dog') return dogBreeds;
    if (selectedSpecies == 'Cat') return catBreeds;
    return [];
  }

  // Pick Birthday
  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2020),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        dateC.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  // Pick Image (Camera or Gallery)
  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.teal),
              title: const Text('Choose from Gallery'),
              onTap: () async {
                final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
                if (picked != null && mounted) setState(() => _imagePath = picked.path);

                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.teal),
              title: const Text('Take a Photo'),
              onTap: () async {
                final picked = await ImagePicker().pickImage(source: ImageSource.camera);
                if (picked != null && mounted) setState(() => _imagePath = picked.path);
                
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- UI Build ---
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),  // Dismiss keyboard cleanly 
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false, // Prevents shifting when keyboard opens
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 4.h),
      
                  // 🐾 Pet Image Picker
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 40.sp,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: _imagePath != null
                          ? FileImage(File(_imagePath!))
                          : const AssetImage("assets/images/profilePic_logo.png") as ImageProvider,
                    ),
                  ),
      
                  SizedBox(height: 5.h),
      
                  // 🐶 Pet Name
                  _roundedTextField("Pet Name", nameC),
                  SizedBox(height: 2.h),
      
                  // 🐾 Species Dropdown
                  _roundedDropdown(
                    "Pet Species",
                    selectedSpecies,
                    speciesList,
                    (value) => setState(() {
                      selectedSpecies = value;
                      selectedBreed = null;
                    }),
                  ),
                  SizedBox(height: 2.h),
      
                  // 🐾 Breed Dropdown
                  _roundedDropdown(
                    "Pet Breed",
                    selectedBreed,
                    getBreeds(),
                    (value) => setState(() => selectedBreed = value),
                  ),
                  SizedBox(height: 2.h),
      
                  // 🐾 Gender Dropdown
                  _roundedDropdown(
                    "Pet Gender",
                    selectedGender,
                    genders,
                    (value) => setState(() => selectedGender = value),
                  ),
                  SizedBox(height: 2.h),
      
                  // 🎂 Birthday Picker
                  GestureDetector(
                    onTap: _pickDate,
                    child: AbsorbPointer(
                      child: _roundedTextField("Select Pet's Birthday", dateC),
                    ),
                  ),
                  SizedBox(height: 3.h),
      
                  // 🟩 Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 6.5.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () async {
                        if (nameC.text.trim().isEmpty ||
                            selectedSpecies == null ||
                            selectedBreed == null ||
                            selectedGender == null ||
                            selectedDate == null) {
                          Get.snackbar(
                            'Error',
                            'Please fill all fields',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.redAccent,
                            colorText: Colors.white,
                          );
                          return;
                        }
      
                        final pet = Pet(
                          name: nameC.text.trim(),
                          species: selectedSpecies ?? '',
                          breed: selectedBreed ?? '',
                          gender: selectedGender ?? '',
                          birthday: selectedDate,
                          imagePath: _imagePath,
                        );
      
                        await petC.addPet(pet);
                        Get.back();
                      },
                      child: Text(
                        "Save Pet",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Rounded Text Field ---
  Widget _roundedTextField(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      readOnly: hint.contains("Birthday"),
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: hint.contains("Birthday")
            ? const Icon(Icons.calendar_today)
            : null,
        contentPadding: EdgeInsets.symmetric(vertical: 1.8.h, horizontal: 4.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.black38, width: 2),
        ),
      ),
    );
  }

  // --- Rounded Dropdown ---
  Widget _roundedDropdown(
    String hint,
    String? value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: Text(hint),
          icon: const Icon(Icons.arrow_drop_down),
          items: items
              .map((item) => DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
