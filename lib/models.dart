// ไฟล์นี้เก็บโมเดลคลาสต่างๆ ไว้รับส่งข้อมูลกับฐานข้อมูล
class PollingStation {
  int? stationId;
  String? stationName;
  String? zone;
  String? province;

  // คอนสตรัคเตอร์
  PollingStation({this.stationId, this.stationName, this.zone, this.province});

  // แปลงจาก Map ข้อมูล SQLite เป็นตัวออบเจกต์
  factory PollingStation.fromMap(Map<String, dynamic> map) {
    return PollingStation(
      stationId: map['station_id'],
      stationName: map['station_name'],
      zone: map['zone'],
      province: map['province'],
    );
  }

  // ห่อออบเจกต์ลง Map ไปจัดการใน Database
  Map<String, dynamic> toMap() {
    return {
      'station_id': stationId,
      'station_name': stationName,
      'zone': zone,
      'province': province,
    };
  }
}

class ViolationType {
  int? typeId;
  String? typeName;
  String? severity;

  // คอนสตรัคเตอร์
  ViolationType({this.typeId, this.typeName, this.severity});

  // แปลงจาก Map ข้อมูล SQLite เป็นตัวออบเจกต์
  factory ViolationType.fromMap(Map<String, dynamic> map) {
    return ViolationType(
      typeId: map['type_id'],
      typeName: map['type_name'],
      severity: map['severity'],
    );
  }

  // ห่อออบเจกต์ลง Map ไปจัดการใน Database
  Map<String, dynamic> toMap() {
    return {
      'type_id': typeId,
      'type_name': typeName,
      'severity': severity,
    };
  }
}

class IncidentReport {
  int? reportId;
  int? stationId;
  int? typeId;
  String? reporterName;
  String? description;
  String? evidencePhoto;
  String? timestamp;

  // คอนสตรัคเตอร์
  IncidentReport({
    this.reportId,
    this.stationId,
    this.typeId,
    this.reporterName,
    this.description,
    this.evidencePhoto,
    this.timestamp,
  });

  // แปลงจาก Map ข้อมูล SQLite เป็นตัวออบเจกต์
  factory IncidentReport.fromMap(Map<String, dynamic> map) {
    return IncidentReport(
      reportId: map['report_id'],
      stationId: map['station_id'],
      typeId: map['type_id'],
      reporterName: map['reporter_name'],
      description: map['description'],
      evidencePhoto: map['evidence_photo'],
      timestamp: map['timestamp'],
    );
  }

  // ห่อออบเจกต์ลง Map ไปจัดการใน Database
  Map<String, dynamic> toMap() {
    return {
      'report_id': reportId,
      'station_id': stationId,
      'type_id': typeId,
      'reporter_name': reporterName,
      'description': description,
      'evidence_photo': evidencePhoto,
      'timestamp': timestamp,
    };
  }
}
