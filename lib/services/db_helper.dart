import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/pet_model.dart';
import '../models/appointment_model.dart';

class DBHelper {
  DBHelper._privateConstructor();
  static final DBHelper instance = DBHelper._privateConstructor();
  Database? _db;

  Future<void> init() async {
    if (_db != null) return;
    String path = join(await getDatabasesPath(), 'petsy.db');
    _db = await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE pets ADD COLUMN imagePath TEXT');
        }
      },
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pets(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        species TEXT,
        breed TEXT,
        gender TEXT,
        birthday TEXT,
        ownerId TEXT,
        imagePath TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE appointments(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        petId INTEGER,
        title TEXT,
        dateTime TEXT,
        location TEXT,
        notes TEXT
      )
    ''');
  }

  // 🐾 PET TABLE METHODS
  Future<int> insertPet(Pet pet) async => await _db!.insert('pets', pet.toMap());

  Future<List<Pet>> getPets(String? ownerId) async {
    final List<Map<String, dynamic>> maps = await _db!.query(
      'pets',
      where: ownerId != null ? 'ownerId = ?' : null,
      whereArgs: ownerId != null ? [ownerId] : null,
    );
    return List.generate(maps.length, (i) => Pet.fromMap(maps[i]));
  }

  // 📅 APPOINTMENT TABLE METHODS
  Future<int> insertAppointment(AppointmentModel appt) async =>
      await _db!.insert('appointments', appt.toMap());

  Future<List<AppointmentModel>> getAppointments() async {
    final List<Map<String, dynamic>> maps = await _db!.query('appointments');
    return List.generate(maps.length, (i) => AppointmentModel.fromMap(maps[i]));
  }

  // 🗑️ DELETE appointment by ID
  Future<int> deleteAppointment(int id) async {
    return await _db!.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
