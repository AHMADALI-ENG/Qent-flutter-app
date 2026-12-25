import 'package:car_store/view/thanks_screen.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class SubmitReportScreen extends StatefulWidget {
  const SubmitReportScreen({super.key});

  @override
  State<SubmitReportScreen> createState() => _SubmitReportScreenState();
}

class _SubmitReportScreenState extends State<SubmitReportScreen> {
  String selectedCategory = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Submit a Report', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('Tell us about the issue so we can review it.', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            const SizedBox(height: 25),

            const Text('Select Category', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 12),

            // شبكة الفئات الأربعة المتناسقة 2x2 كما في تصميم فيجما تماماً
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                _buildCategoryCard('Misleading vehicle\ninformation', HugeIcons.strokeRoundedAlertCircle),
                _buildCategoryCard('Fake Listing', HugeIcons.strokeRoundedCircleLock01),
                _buildCategoryCard('Incorrect location', HugeIcons.strokeRoundedLocation01),
                _buildCategoryCard('Scam or suspicious\nactivity', HugeIcons.strokeRoundedCards01),
              ],
            ),
            const SizedBox(height: 25),

            // حقول المدخلات الإجبارية *
            _buildLabel('Subject *'),
            TextField(
              decoration: InputDecoration(
                hintText: 'Brief summary of the issue',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),

            _buildLabel('Description *'),
            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Please provide as much detail as possible...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),

            // قسم تحميل الملفات الاختيارية الاخترافي (Attachments)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  HugeIcon(icon: HugeIcons.strokeRoundedCloudDownload, color: Colors.black54, size: 20),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Optional Attachments', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Add screenshots (max 3)', style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {},
                    child: const Text('Choose Files', style: TextStyle(color: Colors.black, fontSize: 12)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            // زر الإرسال الرئيسي
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ThankYouScreen()));
                },
                child: const Text('Submit Report', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
    );
  }

  Widget _buildCategoryCard(String title, IconData icon) {
    final isSelected = selectedCategory == title;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isSelected ? Colors.black : Colors.grey[200]!, width: isSelected ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            HugeIcon(icon: icon, color: isSelected ? Colors.black : Colors.grey[400]!, size: 20),
            Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.2)),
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