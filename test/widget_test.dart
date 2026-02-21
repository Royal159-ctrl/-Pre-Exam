// นี่คือการทดสอบ Widget พื้นฐานของ Flutter
//
// ในการทดสอบการทำงานร่วมกับ Widget คุณสามารถใช้ยูทิลิตี้ WidgetTester
// ที่อยู่ในแพ็กเกจ flutter_test ได้ เช่น การทดสอบการแตะ (tap) หรือเลื่อน (scroll)
// นอกจากนี้ยังใช้หา Widget ลูกในโครงสร้าง อ่านข้อความ และตรวจสอบค่าคุณสมบัติต่างๆ ได้

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pre_exam/main.dart';

void main() {
  testWidgets('ทดสอบการเพิ่มค่า Counter เบื้องต้น', (WidgetTester tester) async {
    // สร้างแอปของเราขึ้นมาและเริ่มเรนเดอร์เฟรมแรก
    await tester.pumpWidget(const MyApp());

    // ตรวจสอบว่าตัวเลขเริ่มต้นที่ 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // จำลองการแตะที่ไอคอน '+' และเรนเดอร์เฟรมใหม่
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // ตรวจสอบว่าตัวเลขเพิ่มขึ้นเป็น 1
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
