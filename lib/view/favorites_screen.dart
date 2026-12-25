import 'package:car_store/cubit/store_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../model/rental_car.dart';

// قم باستيراد الـ Cubit والـ Models والـ States الخاصة بك هنا
// import 'package:your_app/cubits/favorite_cubit.dart';
// import 'package:your_app/models/rental_car_model.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // final List<String> categories = ['All', 'For Sale', 'For Rent'];
  // int selectedCategoryIndex = 0;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    // جلب بيانات المفضلة عند فتح الشاشة مباشرة
    _loadFavorites();
  }

  void _loadFavorites() {
    // String? purpose;
    // if (selectedCategoryIndex == 1) purpose = 'sale';
    // if (selectedCategoryIndex == 2) purpose = 'rent';

    context.read<StoreCubit>().fetchFavoriteCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            // شريط البحث وأيقونة الفلتر العلوية
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Row(
                      children: [
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedSearch01,
                          color: Colors.grey[400]!,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value.toLowerCase();
                              });
                            },
                            decoration: InputDecoration(
                              hintText: 'Search your saved car...',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: const Center(
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedSlidersHorizontal,
                      color: Colors.black87,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // // شريط اختيار الفئات (All - For Sale - For Rent)
            // Container(
            //   height: 46,
            //   padding: const EdgeInsets.all(4),
            //   decoration: BoxDecoration(
            //     color: Colors.grey[50],
            //     borderRadius: BorderRadius.circular(25),
            //   ),
            //   child: Row(
            //     children: List.generate(categories.length, (index) {
            //       final isSelected = selectedCategoryIndex == index;
            //       return Expanded(
            //         child: GestureDetector(
            //           onTap: () {
            //             setState(() {
            //               selectedCategoryIndex = index;
            //             });
            //             _loadFavorites();
            //           },
            //           child: Container(
            //             decoration: BoxDecoration(
            //               color: isSelected ? Colors.black : Colors.transparent,
            //               borderRadius: BorderRadius.circular(20),
            //             ),
            //             child: Center(
            //               child: Text(
            //                 categories[index],
            //                 style: TextStyle(
            //                   color: isSelected
            //                       ? Colors.white
            //                       : Colors.grey[600],
            //                   fontWeight: isSelected
            //                       ? FontWeight.bold
            //                       : FontWeight.w500,
            //                   fontSize: 13,
            //                 ),
            //               ),
            //             ),
            //           ),
            //         ),
            //       );
            //     }),
            //   ),
            // ),
            // const SizedBox(height: 25),

            // عنوان القائمة و عدد السيارات
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your saved cars',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // الاستماع لحالة المفضلة من الـ Cubit
            BlocBuilder<StoreCubit, StoreState>(
              builder: (context, state) {
                if (state is FavoriteCarsLoading) {
                  return const SizedBox(
                    height: 300,
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.black),
                    ),
                  );
                } else if (state is FavoriteCarsLoaded) {
                  // تصفية السيارات بناءً على البحث المحتوي
                  final cars = state.response.where((car) {
                    final brandMatch = car.brand.toLowerCase().contains(searchQuery);
                    final modelMatch = car.model.toLowerCase().contains(searchQuery);
                    return brandMatch || modelMatch;
                  }).toList();

                  if (cars.isEmpty) {
                    return SizedBox(
                      height: 300,
                      child: Center(
                        child: Text(
                          'No saved cars found',
                          style: TextStyle(color: Colors.grey[400], fontSize: 14),
                        ),
                      ),
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cars.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      mainAxisExtent: 255,
                    ),
                    itemBuilder: (context, index) {
                      final car = cars[index];
                      return _buildCarCard(car);
                    },
                  );
                } else if (state is FavoriteCarsFailure) {
                  return SizedBox(
                    height: 300,
                    child: Center(
                      child: Text(
                        'Failed to load favorites: ${state.message}',
                        style: const TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // كارت السيارة مع معالجة الصور القادمة من الـ API ورابط الحذف الاحترافي
  Widget _buildCarCard(RentalCar car) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                padding: const EdgeInsets.all(8),
                child: car.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                  imageUrl: car.imageUrl[0],
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.black12,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(
                    Icons.directions_car_outlined,
                    color: Colors.grey,
                  ),
                )
                    : const Icon(Icons.directions_car_outlined, color: Colors.grey),
              ),

              // زر الحذف من المفضلة بأسلوب أنيق مع نافذة تأكيد Alert Dialog
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () => _showRemoveConfirmationDialog(car),
                  child: const CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite_rounded,
                      color: Colors.red,
                      size: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // تفاصيل السيارة
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${car.brand} ${car.model}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${4.5.toStringAsFixed(1)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.star_rounded,
                      color: Colors.amber,
                      size: 14,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedLocation01,
                      color: Colors.grey[400]!,
                      size: 12,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        car.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${car.price.round()}/Day',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A202C),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${car.year}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // حوار تأكيد إزالة السيارة من المفضلة (Confirmation Alert Dialog)
  void _showRemoveConfirmationDialog(RentalCar car) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Remove from Favorites?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to remove ${car.brand} ${car.model} from your saved list?',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.grey[600], fontSize: 13),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                Navigator.pop(dialogContext); // إغلاق الحوار

                // حذف السيارة من المفضلة وإعادة تحميل القائمة
                await context
                    .read<StoreCubit>()
                    .removeCarFromFavorites(car.id);

                _loadFavorites(); // إعادة جلب السيارات بعد الحذف
              },
              child: const Text(
                'Remove',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ],
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.grey[50],
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
              size: 14,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      title: const Text(
        'Favorites',
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.grey[50],
            child: const Icon(Icons.more_horiz, color: Colors.black),
          ),
        ),
      ],
    );
  }
}