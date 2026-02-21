// ไฟล์นี้เป็นหน้าจอสำหรับกรอกแบบฟอร์มแจ้งเหตุ
import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'models.dart';

class ReportFormScreen extends StatefulWidget {
  @override
  _ReportFormScreenState createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  // กล่องรับข้อความ
  TextEditingController nameController = TextEditingController();
  TextEditingController descController = TextEditingController();

  // ตัวแปรเก็บค่าดรอปดาวน์
  int? selectedStation;
  int? selectedType;

  // ลิสต์รับค่าตัวเลือก
  List<PollingStation> stations = [];
  List<ViolationType> types = [];

  // ฟังก์ชันเริ่มต้นตอนเปิดหน้า
  @override
  void initState() {
    super.initState();
    loadDropdowns();
  }

  // ฟังก์ชันโหลดข้อมูลเข้าดรอปดาวน์
  void loadDropdowns() async {
    var dbStations = await DatabaseHelper.instance.getStations();
    var dbTypes = await DatabaseHelper.instance.getViolationTypes();
    setState(() {
      stations = dbStations;
      types = dbTypes;
    });
  }

  // ฟังก์ชันกดบันทึกแล้วเซฟลงฐานข้อมูล
  void saveData() async {
    if (selectedStation != null && selectedType != null && nameController.text.isNotEmpty) {
      var data = IncidentReport(
        stationId: selectedStation,
        typeId: selectedType,
        reporterName: nameController.text,
        description: descController.text,
        evidencePhoto: '', 
        timestamp: DateTime.now().toString(),
      );
      
      await DatabaseHelper.instance.insertIncident(data);
      
      // กลับไปหน้าก่อนหน้านี้
      Navigator.pop(context);
    }
  }

  // ฟังก์ชันวาด UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('เพิ่มข้อมูลแจ้งเหตุ')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text('สถานที่เกิดเหตุ:'),
            DropdownButton<int>(
              value: selectedStation,
              hint: Text('เลือกหน่วยเลือกตั้ง'),
              isExpanded: true,
              items: stations.map((tmp) {
                return DropdownMenuItem<int>(
                  value: tmp.stationId,
                  child: Text('${tmp.stationName} (${tmp.province})'),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedStation = val;
                });
              },
            ),
            SizedBox(height: 15),
            Text('ประเภทความผิด:'),
            DropdownButton<int>(
              value: selectedType,
              hint: Text('เลือกประเภทการทำผิด'),
              isExpanded: true,
              items: types.map((tmp) {
                return DropdownMenuItem<int>(
                  value: tmp.typeId,
                  child: Text('${tmp.typeName}'),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedType = val;
                });
              },
            ),
            SizedBox(height: 15),
            TextField(
              controller: nameController,
              keyboardType: TextInputType.text,
              autofillHints: const [AutofillHints.name],
              autocorrect: false,
              enableSuggestions: false,
              smartDashesType: SmartDashesType.disabled,
              smartQuotesType: SmartQuotesType.disabled,
              decoration: InputDecoration(labelText: 'ชื่อผู้รายงาน (ผู้แจ้ง)'),
            ),
            SizedBox(height: 15),
            TextField(
              controller: descController,
              keyboardType: TextInputType.multiline,
              autocorrect: false,
              enableSuggestions: false,
              smartDashesType: SmartDashesType.disabled,
              smartQuotesType: SmartQuotesType.disabled,
              decoration: InputDecoration(labelText: 'รายละเอียดเหตุการณ์'),
              maxLines: 4,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: saveData,
              child: Text('บันทึกข้อมูล'),
            )
          ],
        ),
      ),
    );
  }
}
