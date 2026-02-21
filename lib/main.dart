// ไฟล์รันโปรเจ็คหลัก ใช้ผูกกับหน้าต่างๆ ไว้เปิดไปยังส่วนอื่นๆ
import 'package:flutter/material.dart';
import 'report_form_screen.dart';
import 'report_list_screen.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// ฟังก์ชันเริ่มทำงาน
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // ฟังก์ชันรัน UI แอปตั้งต้น
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Election Report Application',
      theme: ThemeData(
        primarySwatch: Colors.green,
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('th', 'TH'), // Thai
        Locale('en', 'US'), // English
      ],
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  // ฟังก์ชันสร้างหน้าจอแรกสุด
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('แอปแจ้งเหตุเลือกตั้ง'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReportFormScreen()),
                );
              },
              child: Text('ไปหน้าเพิ่มเหตุการณ์', style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReportListScreen()),
                );
              },
              child: Text('ไปหน้าดูรายการที่แจ้ง', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
