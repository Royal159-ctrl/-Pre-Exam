// ไฟล์นี้แสดงรายการผลการแจ้งเหตุทุจริตทั้งหมดในแอปพลิเคชัน
import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'models.dart';

class ReportListScreen extends StatefulWidget {
  @override
  _ReportListScreenState createState() => _ReportListScreenState();
}

class _ReportListScreenState extends State<ReportListScreen> {

  // ฟังก์ชันดึงประวัติเพื่อไปแสดงในหน้าจอ
  Future<List<IncidentReport>> getListData() async {
    return await DatabaseHelper.instance.getAllIncidents();
  }

  // ฟังก์ชันวาดหน้าจอทั้งหมดและแสดงเป็นลิสต์
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ประวัติการแจ้งเหตุ'),
      ),
      body: FutureBuilder<List<IncidentReport>>(
        future: getListData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('มีปัญหาบางอย่างเกิดขึ้น'));
          }
          
          var result = snapshot.data;
          if (result == null || result.isEmpty) {
            return Center(child: Text('ไม่มีข้อมูลให้แสดง'));
          }

          return ListView.builder(
            itemCount: result.length,
            itemBuilder: (context, index) {
              var data = result[index];
              return Dismissible(
                key: Key(data.reportId.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) async {
                  if (data.reportId != null) {
                    await DatabaseHelper.instance.deleteIncident(data.reportId!);
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('ลบการแจ้งเหตุเรียบร้อยแล้ว')),
                    );
                  }
                },
                child: Card(
                  margin: EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text('คนแจ้ง: ${data.reporterName}'),
                    subtitle: Text('อธิบาย: ${data.description}\nเวลาที่เกิด: ${data.timestamp}'),
                    isThreeLine: true,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
