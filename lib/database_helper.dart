import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

class Customer {
  final int? id;
  final String name;
  final String phone;
  final String simNumber;
  final String simProvider;
  final String registrationDate;
  final String idProofType;
  final String idProofNumber;
  final String addressProofType;
  final String addressProofNumber;
  final String currentAddress;
  final String permanentAddress;
  final String altPhone;

  Customer({
    this.id,
    required this.name,
    required this.phone,
    required this.simNumber,
    required this.simProvider,
    required this.registrationDate,
    required this.idProofType,
    required this.idProofNumber,
    required this.addressProofType,
    required this.addressProofNumber,
    required this.currentAddress,
    required this.permanentAddress,
    required this.altPhone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'simNumber': simNumber,
      'simProvider': simProvider,
      'registrationDate': registrationDate,
      'idProofType': idProofType,
      'idProofNumber': idProofNumber,
      'addressProofType': addressProofType,
      'addressProofNumber': addressProofNumber,
      'currentAddress': currentAddress,
      'permanentAddress': permanentAddress,
      'altPhone': altPhone,
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      simNumber: map['simNumber'],
      simProvider: map['simProvider'],
      registrationDate: map['registrationDate'],
      idProofType: map['idProofType'],
      idProofNumber: map['idProofNumber'],
      addressProofType: map['addressProofType'],
      addressProofNumber: map['addressProofNumber'],
      currentAddress: map['currentAddress'],
      permanentAddress: map['permanentAddress'],
      altPhone: map['altPhone'],
    );
  }
}

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('customers.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // Initialize FFI if not on mobile
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT NOT NULL,
        simNumber TEXT NOT NULL,
        simProvider TEXT NOT NULL,
        registrationDate TEXT NOT NULL,
        idProofType TEXT NOT NULL,
        idProofNumber TEXT NOT NULL,
        addressProofType TEXT NOT NULL,
        addressProofNumber TEXT NOT NULL,
        currentAddress TEXT NOT NULL,
        permanentAddress TEXT NOT NULL,
        altPhone TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertCustomer(Customer customer) async {
    final db = await instance.database;
    return await db.insert('customers', customer.toMap());
  }

  Future<List<Customer>> getCustomers() async {
    final db = await instance.database;
    final result = await db.query('customers');
    return result.map((map) => Customer.fromMap(map)).toList();
  }

  Future<List<Customer>> searchCustomers({
    String? name,
    String? idNumber,
    String? date,
  }) async {
    final db = await instance.database;
    final whereClauses = <String>[];
    final whereArgs = <dynamic>[];

    if (name != null && name.isNotEmpty) {
      whereClauses.add('name LIKE ?');
      whereArgs.add('%$name%');
    }
    if (idNumber != null && idNumber.isNotEmpty) {
      whereClauses.add('idProofNumber LIKE ?');
      whereArgs.add('%$idNumber%');
    }
    if (date != null && date.isNotEmpty) {
      whereClauses.add('registrationDate LIKE ?');
      whereArgs.add('%$date%');
    }

    final whereString = whereClauses.isNotEmpty ? whereClauses.join(' AND ') : null;

    final result = await db.query(
      'customers',
      where: whereString,
      whereArgs: whereArgs,
    );
    return result.map((map) => Customer.fromMap(map)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
