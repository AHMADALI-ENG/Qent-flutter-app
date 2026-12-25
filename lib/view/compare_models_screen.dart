import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../model/rental_car.dart';

class CompareModelsScreen extends StatelessWidget {
  final RentalCar car1;
  final RentalCar car2;

  const CompareModelsScreen({super.key, required this.car1, required this.car2});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Compare Models',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz_rounded, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الكروت العلوية للسيارات للمقارنة البصرية
            Row(
              children: [
                Expanded(child: _buildCarSummaryCard(car1)),
                const SizedBox(width: 12),
                Expanded(child: _buildCarSummaryCard(car2)),
              ],
            ),
            const SizedBox(height: 25),

            Center(
              child: Text(
                'TECHNICAL SPECIFICATIONS',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.2),
              ),
            ),
            const SizedBox(height: 15),

            // جدول مقارنة المواصفات التقنية (كما في تصميم Figma)
            _buildCompareRow(title: 'Price / Day', value1: '\$${car1.price}', value2: '\$${car2.price}', highlightLower: true),
            _buildCompareRow(title: 'Year', value1: '2023', value2: '2022'), // بيانات وهمية لحين ربط البيك إند
            _buildCompareRow(title: 'Mileage', value1: '5,000 mi', value2: '12,000 mi', highlightLower: true),
            _buildCompareRow(title: 'Transmission', value1: 'Automatic', value2: 'Automatic'),
            _buildCompareRow(title: 'Availability', value1: 'Immediate', value2: '2 Days', isStatus: true),

            const SizedBox(height: 30),

            // أزرار الإجراءات السريعة بالأسفل
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () {},
                    child: Text('Choose ${car1.brand.split(' ')[0]}', style: const TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () {},
                    child: Text('Choose ${car2.brand.split(' ')[0]}', style: const TextStyle(color: Colors.black)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // كارت مخلص السيارة العلوي
  Widget _buildCarSummaryCard(RentalCar car) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50]?.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CachedNetworkImage(
            imageUrl: car.imageUrl[0],
            height: 90,
            width: double.infinity,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 8),
          Text(car.brand, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 4),
          Row(
            children: const [
              Text('5.0', style: TextStyle(fontSize: 12, color: Colors.grey)),
              Icon(Icons.star_rounded, color: Colors.amber, size: 14),
            ],
          ),
        ],
      ),
    );
  }

  // بناء أسطر المقارنة الفردية بشكل متطابق مع Figma
  Widget _buildCompareRow({
    required String title,
    required String value1,
    required String value2,
    bool highlightLower = false,
    bool isStatus = false,
  }) {
    // منطق بسيط لتلوين الخيار الأفضل باللون الأخضر الخفيف (مثل Figma لـ $33,000)
    bool val1Selected = false;
    bool val2Selected = false;

    if (highlightLower) {
      try {
        double num1 = double.parse(value1.replaceAll(RegExp(r'[^0-9.]'), ''));
        double num2 = double.parse(value2.replaceAll(RegExp(r'[^0-9.]'), ''));
        if (num1 < num2) val1Selected = true;
        if (num2 < num1) val2Selected = true;
      } catch (_) {}
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isStatus && value1 == 'Immediate'
                        ? Colors.green[50]
                        : (val1Selected ? Colors.green[50] : Colors.grey[50]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      value1,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: isStatus && value1 == 'Immediate' ? Colors.green[700] : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isStatus && value2 == 'Immediate'
                        ? Colors.green[50]
                        : (val2Selected ? Colors.green[50] : Colors.grey[50]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      value2,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: isStatus && value2 == 'Immediate' ? Colors.green[700] : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20, thickness: 0.5),
        ],
      ),
    );
  }
}