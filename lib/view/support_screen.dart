import 'package:car_store/view/submit_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../widget/custom_button_icon.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'How can we help?',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 8),
            Text(
              'Find answers or get in touch with our team of specialists.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.4),
            ),
            const SizedBox(height: 30),

            // قائمة الخيارات العلوية
            _buildSupportOption(
              icon: HugeIcons.strokeRoundedQuestion,
              title: 'FAQs',
              subtitle: 'Browse common questions',
              onTap: () {},
            ),
            _buildSupportOption(
              icon: HugeIcons.strokeRoundedCustomerService,
              title: 'Contact Support',
              subtitle: 'Chat with our agents 24/7',
              onTap: () {},
            ),
            _buildSupportOption(
              icon: HugeIcons.strokeRoundedAlertCircle,
              title: 'Report an Issue',
              subtitle: 'Technical bugs or safety concerns',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const SubmitReportScreen()));
              },
            ),
            _buildSupportOption(
              icon: HugeIcons.strokeRoundedDocumentCode,
              title: 'Terms & Policies',
              subtitle: 'Our guidelines and legal info',
              onTap: () {},
            ),

            const SizedBox(height: 25),

            // بنر الأمان السفلي (Safety First)
            Container(
              width: double.infinity,
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage('assets/images/img.png'), // ضع مسار صورتك هنا
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Safety First', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 4),
                    Text('Learn how we protect our buyers and sellers.', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
            ),
            const Spacer(),

            // الزر الأسفل المستدير بالكامل
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: CustomButtonIcon(text: 'Support Hub', color: Colors.black, colorText: Colors.white, image: HugeIcon(icon: HugeIcons.strokeRoundedMessageQuestion, color: Colors.white),)
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              HugeIcon(icon: icon, color: Colors.black87, size: 22),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                ],
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

// الـ AppBar المشترك الموحد بالتصميم لجميع الشاشات الثلاث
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