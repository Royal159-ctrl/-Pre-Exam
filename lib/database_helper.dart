// ไฟล์นี้ใช้สำหรับจัดการฐานข้อมูล SQLite (สร้างตาราง, เพิ่มข้อมูล, ดึงข้อมูล)
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'models.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // ฟังก์ชันดาวน์โหลดหรือเปิดใช้งานฐานข้อมูล
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  // ฟังก์ชันสร้างไฟล์และตั้งค่าฐานข้อมูล
  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'election.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: createTables,
    );
  }

  // ฟังก์ชันสร้างตารางและใส่ข้อมูลเริ่มต้น (mock data)
  Future<void> createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE polling_station (
        station_id INTEGER PRIMARY KEY,
        station_name TEXT,
        zone TEXT,
        province TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE violation_type (
        type_id INTEGER PRIMARY KEY,
        type_name TEXT,
        severity TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE incident_report (
        report_id INTEGER PRIMARY KEY AUTOINCREMENT,
        station_id INTEGER,
        type_id INTEGER,
        reporter_name TEXT,
        description TEXT,
        evidence_photo TEXT,
        timestamp TEXT
      )
    ''');

    // ใส่ข้อมูลสมมติของสถานที่หน่วยเลือกตั้ง
    await db.insert('polling_station', {'station_id': 1, 'station_name': 'โรงเรียนบ้านหนองบัว', 'zone': 'เขต 1', 'province': 'เชียงใหม่'});
    await db.insert('polling_station', {'station_id': 2, 'station_name': 'ศาลาประชาคม', 'zone': 'เขต 2', 'province': 'กรุงเทพฯ'});

    // ใส่ข้อมูลสมมติของชนิดความผิด
    await db.insert('violation_type', {'type_id': 1, 'type_name': 'ซื้อเสียง', 'severity': 'สูง'});
    await db.insert('violation_type', {'type_id': 2, 'type_name': 'แจกเงิน', 'severity': 'สูง'});
    await db.insert('violation_type', {'type_id': 3, 'type_name': 'ทำลายป้ายโฆษณา', 'severity': 'ปานกลาง'});
  }

  // ฟังก์ชันเพิ่มเหตุการณ์ลงตาราง
  Future<int> insertIncident(IncidentReport report) async {
    Database db = await instance.database;
    return await db.insert('incident_report', report.toMap());
  }

  // ฟังก์ชันดึงประวัติมาทั้งหมด
  Future<List<IncidentReport>> getAllIncidents() async {
    Database db = await instance.database;
    var result = await db.query('incident_report', orderBy: 'report_id DESC');
    List<IncidentReport> data = [];
    for (var i = 0; i < result.length; i++) {
      data.add(IncidentReport.fromMap(result[i]));
    }
    return data;
  }

  // ฟังก์ชันลบเหตุการณ์ตาม report_id
  Future<int> deleteIncident(int reportId) async {
    Database db = await instance.database;
    return await db.delete('incident_report', where: 'report_id = ?', whereArgs: [reportId]);
  }

  // ฟังก์ชันดึงสถานีเพื่อเอาไปใช้ใน Dropdown
  Future<List<PollingStation>> getStations() async {
    Database db = await instance.database;
    var result = await db.query('polling_station');
    List<PollingStation> tmp = [];
    for (var d in result) {
      tmp.add(PollingStation.fromMap(d));
    }
    return tmp;
  }

  // ฟังก์ชันดึงประเภทการทำผิดไปใช้ใน Dropdown
  Future<List<ViolationType>> getViolationTypes() async {
    Database db = await instance.database;
    var result = await db.query('violation_type');
    List<ViolationType> data = result.map((row) => ViolationType.fromMap(row)).toList();
    return data;
  }
}
