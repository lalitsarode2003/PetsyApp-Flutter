class Pet {
  int? id;
  String name;
  String species;
  String breed;
  String gender;
  DateTime? birthday;
  String? ownerId;
  String? imagePath;

  Pet({
    this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.gender,
    this.birthday,
    this.ownerId,
    this.imagePath,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'species': species,
        'breed': breed,
        'gender': gender,
        'birthday': birthday?.toIso8601String(),
        'ownerId': ownerId,
        'imagePath': imagePath,
      };

  factory Pet.fromMap(Map<String, dynamic> map) => Pet(
        id: map['id'],
        name: map['name'],
        species: map['species'],
        breed: map['breed'],
        gender: map['gender'],
        birthday: map['birthday'] != null ? DateTime.parse(map['birthday']) : null,
        ownerId: map['ownerId'],
        imagePath: map['imagePath'],
      );
}
