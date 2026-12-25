import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            // الدائرة السوداء وبداخلها رمز التحقق (العلامة النظيفة لتأكيد الإرسال)
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.black,
              child: HugeIcon(icon: HugeIcons.strokeRoundedTick01, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 24),

            const Text(
              'Thank you',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Your report has been submitted successfully. Our support team will review it shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.5),
              ),
            ),
            const SizedBox(height: 35),

            // صندوق رقم التذكرة / الحالة (CASE ID) المصمم بنفس أبعاد فيجما الهندسية
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[100]!),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CASE ID', style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      const SizedBox(height: 4),
                      const Text('#QT-9821-X', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black)),
                    ],
                  ),
                  const Spacer(),
                  // زر نسخ الـ ID السريع الموضح بالرسمة
                  CircleAvatar(
                    backgroundColor: Colors.grey[50],
                    radius: 18,
                    child: const HugeIcon(icon: HugeIcons.strokeRoundedCopyLink, color: Colors.black54, size: 16),
                  )
                ],
              ),
            ),

            const Spacer(),

            // زر الإنهاء النهائي للعودة
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  // العودة للشاشة الرئيسية للدعم
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('Done', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

PreferredSizeWidget _buildAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    leading: Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        backgroundColor: Colors.grey[50],
        child: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 16),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    ),
    title: const Text('Support', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
    centerTitle: true,
    actions: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.grey[50],
          child: const Icon(Icons.more_horiz, color: Colors.black),
        ),
      )
    ],
  );
}