class AppointmentModel {
  int? id;
  int petId;
  String title;
  DateTime dateTime;
  String? location;
  String? notes;

  AppointmentModel({
    this.id,
    required this.petId,
    required this.title,
    required this.dateTime,
    this.location,
    this.notes,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'petId': petId,
        'title': title,
        'dateTime': dateTime.toIso8601String(),
        'location': location,
        'notes': notes,
      };

  factory AppointmentModel.fromMap(Map<String, dynamic> map) =>
      AppointmentModel(
        id: map['id'],
        petId: map['petId'],
        title: map['title'],
        dateTime: DateTime.parse(map['dateTime']),
        location: map['location'],
        notes: map['notes'],
      );
}
