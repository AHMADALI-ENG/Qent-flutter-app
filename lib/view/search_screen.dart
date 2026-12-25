// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:car_store/cubit/sale_cubit.dart';
// import 'package:car_store/cubit/search_cubit.dart';
// import 'package:car_store/cubit/store_cubit.dart';
// import 'package:car_store/model/rental_car.dart';
// import 'package:car_store/view/details_screen_sale.dart';
// import 'package:car_store/view/notification_screen.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hugeicons/hugeicons.dart';
//
// import '../widget/custom_text_field.dart';
// import 'compare_models_screen.dart';
// import 'details_screen.dart';
//
// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends State<SearchScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
//         child: SafeArea(
//           child: GestureDetector(
//             onTap: () {
//               FocusScope.of(context).unfocus();
//             },
//             child: BlocBuilder<StoreCubit, StoreState>(
//               builder: (context, state) {
//                 if (state is RentalCarLoaded) {
//                   var allCars = state.cars;
//                   return BlocProvider(
//                     create: (_) => SearchCubit(allCars),
//                     child: SearchBody(),
//                   );
//                 } else if (state is RentalCarLoading) {
//                   Center(child: CircularProgressIndicator());
//                 }
//                 return Text('لا يوجد بيانات');
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class DefaultSearchScreen extends StatefulWidget {
//   const DefaultSearchScreen({super.key});
//
//   @override
//   State<DefaultSearchScreen> createState() => _DefaultSearchScreenState();
// }
//
// class _DefaultSearchScreenState extends State<DefaultSearchScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//               vertical: 8.0,
//             ),
//             child: Column(
//               children: [
//
//               ],
//             ),
//           ),
//           Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Recommend For You to Rent',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     'View All',
//                     style: TextStyle(fontSize: 12, color: Colors.grey),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10),
//               SizedBox(
//                 height: 500,
//                 child: BlocBuilder<StoreCubit, StoreState>(
//                   builder: (context, state) {
//                     if (state is RentalCarLoading) {
//                       return Center(
//                         child: CircularProgressIndicator(color: Colors.black),
//                       );
//                     } else if (state is RentalCarLoaded) {
//                       return SizedBox(
//                         height: 500,
//                         child: GridView.builder(
//                           shrinkWrap: true,
//                           itemCount: state.cars.length,
//                           gridDelegate:
//                               SliverGridDelegateWithFixedCrossAxisCount(
//                                 crossAxisCount: 2,
//                                 mainAxisSpacing: 0.5,
//                                 mainAxisExtent: 250,
//                               ),
//                           itemBuilder: (context, index) {
//                             var car = state.cars[state.cars.length - index - 1];
//                             return GestureDetector(
//                               onTap: () {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         DetailsScreen(list: car),
//                                   ),
//                                 );
//                               },
//                               child: Stack(
//                                 children: [
//                                   Container(
//                                     height: 240,
//                                     width: 180,
//                                     decoration: BoxDecoration(
//                                       color: Colors.grey[100],
//                                       borderRadius: BorderRadius.all(
//                                         Radius.circular(20),
//                                       ),
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8.0,
//                                         vertical: 2.0,
//                                       ),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           CachedNetworkImage(
//                                             placeholder: (context, url) =>
//                                                 CircularProgressIndicator(
//                                                   color: Colors.black,
//                                                 ),
//                                             imageUrl: car.imageUrl[0],
//                                             width: 130,
//                                             height: 130,
//                                           ),
//                                           Text(
//                                             car.brand,
//                                             style: TextStyle(
//                                               fontSize: 12,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 '5.0',
//                                                 style: TextStyle(
//                                                   fontSize: 12,
//                                                   color: Colors.grey,
//                                                 ),
//                                               ),
//                                               SizedBox(width: 2),
//                                               Icon(
//                                                 Icons.star_rounded,
//                                                 color: Colors.amber,
//                                                 size: 18,
//                                               ),
//                                             ],
//                                           ),
//                                           Row(
//                                             children: [
//                                               HugeIcon(
//                                                 icon: HugeIcons
//                                                     .strokeRoundedLocation01,
//                                                 color: Colors.grey,
//                                                 size: 13,
//                                               ),
//                                               Text(
//                                                 car.location,
//                                                 style: TextStyle(
//                                                   fontSize: 12,
//                                                   color: Colors.grey,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                           SizedBox(height: 10),
//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   HugeIcon(
//                                                     icon: HugeIcons
//                                                         .strokeRoundedDollarCircle,
//                                                     color: Colors.grey,
//                                                     size: 13,
//                                                   ),
//                                                   Text(
//                                                     ' ${car.price}\$',
//                                                     style: TextStyle(
//                                                       fontSize: 12,
//                                                       color: Colors.black,
//                                                       fontWeight:
//                                                           FontWeight.bold,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                               GestureDetector(
//                                                 onTap: () {
//                                                   Navigator.of(context).push(
//                                                     MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           DetailsScreen(
//                                                             list: car,
//                                                           ),
//                                                     ),
//                                                   );
//                                                 },
//                                                 child: Container(
//                                                   padding: EdgeInsets.all(8),
//                                                   decoration: BoxDecoration(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                           20,
//                                                         ),
//                                                     color: Colors.black,
//                                                   ),
//                                                   child: Text(
//                                                     'Book now',
//                                                     style: TextStyle(
//                                                       color: Colors.white,
//                                                       fontSize: 12,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   Positioned(
//                                     top: 15,
//                                     right: 15,
//                                     child: CircleAvatar(
//                                       radius: 16,
//                                       backgroundColor: Colors.white60,
//                                       child: HugeIcon(
//                                         icon: HugeIcons.strokeRoundedFavourite,
//                                         color: Colors.black,
//                                         size: 20,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         ),
//                       );
//                     } else if (state is RentalCarFailure) {
//                       Center(child: Text("Error: ${state.message}"));
//                     }
//                     return Center(child: Text('ooops!!!'));
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
// class SearchBody extends StatefulWidget {
//   const SearchBody({super.key});
//
//   @override
//   State<SearchBody> createState() => _SearchBodyState();
// }
//
// class _SearchBodyState extends State<SearchBody> {
//   final List<Map<String, String>> brands = [
//     {'path': 'assets/images/All.png', 'nameBrand': 'All'},
//     {'path': 'assets/images/Ferarri.png', 'nameBrand': 'Ferrari'},
//     {'path': 'assets/images/Tesla.png', 'nameBrand': 'Tesla'},
//     {'path': 'assets/images/BMW.png', 'nameBrand': 'BMW'},
//     {'path': 'assets/images/Lamborghini.png', 'nameBrand': 'Lamborghini'},
//   ];
//
//   int currentIndex = 0;
//   TextEditingController search = TextEditingController();
//
//   // --- متغيرات وضع التحديد والمقارنة ---
//   bool isSelectionMode = false;
//   List<RentalCar> selectedCars = [];
//
//   void _toggleSelection(RentalCar car) {
//     setState(() {
//       if (selectedCars.contains(car)) {
//         selectedCars.remove(car);
//         if (selectedCars.isEmpty) isSelectionMode = false;
//       } else {
//         // نحدد حد أقصى سيارتين للمقارنة كمثال، أو اتركها مفتوحة
//         if (selectedCars.length < 2) {
//           selectedCars.add(car);
//         } else {
//           // استبدال السيارة الثانية بالجديدة أو إظهار تنبيه
//           selectedCars.removeAt(1);
//           selectedCars.add(car);
//         }
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SearchCubit, SearchState>(
//       builder: (context, state) {
//         List<RentalCar> result = [];
//         if (state is SearchLoaded) {
//           result = state.result;
//         }
//
//         return Scaffold(
//           backgroundColor: Colors.white,
//           body: Stack(
//             children: [
//               SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     CustomAppBar(text: 'Search'),
//                     const SizedBox(height: 15),
//                     // ... (قسم حقل البحث المتبقي كما هو بدون تغيير) ...
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SizedBox(
//                             height: 50,
//                             child: CustomTextField(
//                               onChanged: (value) {
//                                 BlocProvider.of<SearchCubit>(
//                                   context,
//                                 ).search(value);
//                               },
//                               obSecureText: false,
//                               text: 'Search',
//                               iconPrefix: Icons.search_sharp,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 15),
//                         const CircleAvatar(
//                           backgroundColor: Colors.grey,
//                           radius: 25,
//                           child: CircleAvatar(
//                             backgroundColor: Colors.white,
//                             radius: 24,
//                             child: Icon(Icons.tune_sharp, color: Colors.grey),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     // ... (قسم قائمة البراندات الأفقية كما هي) ...
//                     SizedBox(
//                       height: 60,
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 8.0),
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: brands.length,
//                           itemBuilder: (BuildContext context, int index) {
//                             return Padding(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12.0,
//                                 vertical: 0.0,
//                               ),
//                               child: GestureDetector(
//                                 onTap: () {
//                                   currentIndex = index;
//                                   setState(() {});
//                                 },
//                                 child: currentIndex == index
//                                     ? Container(
//                                         padding: EdgeInsets.only(
//                                           right: 12.0,
//                                           bottom: 4.0,
//                                           top: 4.0,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(
//                                             30,
//                                           ),
//                                           border: BoxBorder.all(
//                                             color: Colors.black87,
//                                             width: 2.0,
//                                           ),
//                                         ),
//                                         child: Row(
//                                           children: [
//                                             Image.asset(
//                                               brands[index]['path']!,
//                                               width: 50,
//                                               height: 50,
//                                             ),
//                                             SizedBox(width: 4),
//                                             Text(
//                                               brands[index]['nameBrand']!,
//                                               style: TextStyle(
//                                                 // color: Colors.white,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     : Row(
//                                         children: [
//                                           Image.asset(
//                                             brands[index]['path']!,
//                                             width: 50,
//                                             height: 50,
//                                           ),
//                                           SizedBox(width: 4),
//                                           Text(brands[index]['nameBrand']!),
//                                         ],
//                                       ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     result.isEmpty
//                         ? const DefaultSearchScreen()
//                         :
//                     GridView.builder(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12.0,
//                               vertical: 10,
//                             ),
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             itemCount: result.length,
//                             gridDelegate:
//                                 const SliverGridDelegateWithFixedCrossAxisCount(
//                                   crossAxisCount: 2,
//                                   mainAxisSpacing: 12,
//                                   crossAxisSpacing: 12,
//                                   mainAxisExtent: 260,
//                                 ),
//                             itemBuilder: (context, index) {
//                               final car = result[index];
//                               final isSelected = selectedCars.contains(car);
//
//                               return GestureDetector(
//                                 onTap: () {
//                                   if (isSelectionMode) {
//                                     _toggleSelection(car);
//                                   } else {
//                                     Navigator.of(context).push(
//                                       MaterialPageRoute(
//                                         builder: (context) =>
//                                             DetailsScreen(list: car),
//                                       ),
//                                     );
//                                   }
//                                 },
//                                 onLongPress: () {
//                                   print(
//                                     "************************************$isSelectionMode",
//                                   );
//                                   if (!isSelectionMode) {
//                                     setState(() {
//                                       isSelectionMode = true;
//                                       _toggleSelection(car);
//                                     });
//                                   }
//                                 },
//                                 child: AnimatedContainer(
//                                   duration: const Duration(milliseconds: 200),
//                                   decoration: BoxDecoration(
//                                     color: Colors.grey[100],
//                                     borderRadius: BorderRadius.circular(20),
//                                     border: Border.all(
//                                       color: isSelected
//                                           ? Colors.black87
//                                           : Colors.transparent,
//                                       width: 2.5,
//                                     ),
//                                     boxShadow: isSelected
//                                         ? [
//                                             BoxShadow(
//                                               color: Colors.black12,
//                                               blurRadius: 8,
//                                               offset: Offset(0, 4),
//                                             ),
//                                           ]
//                                         : [],
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         // صورة السيارة والتحكم بالأيقونة العلوية
//                                         Stack(
//                                           children: [
//                                             Center(
//                                               child: CachedNetworkImage(
//                                                 placeholder: (context, url) =>
//                                                     const CircularProgressIndicator(
//                                                       color: Colors.black,
//                                                     ),
//                                                 imageUrl: car.imageUrl[0],
//                                                 width: 120,
//                                                 height: 120,
//                                                 fit: BoxFit.contain,
//                                               ),
//                                             ),
//                                             Positioned(
//                                               top: 5,
//                                               right: 5,
//                                               child: GestureDetector(
//                                                 onTap: () {
//                                                   if (isSelectionMode) {
//                                                     _toggleSelection(car);
//                                                   } else {
//                                                     // هنا منطق المفضلة العادي الخاص بك
//                                                   }
//                                                 },
//                                                 child: CircleAvatar(
//                                                   radius: 16,
//                                                   backgroundColor: isSelected
//                                                       ? Colors.black
//                                                       : Colors.white60,
//                                                   child: Icon(
//                                                     isSelectionMode
//                                                         ? (isSelected
//                                                               ? Icons
//                                                                     .check_circle_rounded
//                                                               : Icons
//                                                                     .radio_button_unchecked_rounded)
//                                                         : Icons
//                                                               .favorite_border_rounded,
//                                                     // استبدلها بـ HugeIcon الخاص بك إذا رغبت
//                                                     color: isSelected
//                                                         ? Colors.white
//                                                         : Colors.black,
//                                                     size: 18,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         Text(
//                                           car.brand,
//                                           style: const TextStyle(
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                         const SizedBox(height: 2),
//                                         Row(
//                                           children: [
//                                             const Text(
//                                               '5.0',
//                                               style: TextStyle(
//                                                 fontSize: 11,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             const SizedBox(width: 2),
//                                             const Icon(
//                                               Icons.star_rounded,
//                                               color: Colors.amber,
//                                               size: 14,
//                                             ),
//                                             const Spacer(),
//                                             const Icon(
//                                               Icons.location_on_outlined,
//                                               color: Colors.grey,
//                                               size: 12,
//                                             ),
//                                             Text(
//                                               car.location,
//                                               style: const TextStyle(
//                                                 fontSize: 11,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         const Spacer(),
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text(
//                                               ' \$${car.price}/day',
//                                               style: const TextStyle(
//                                                 fontSize: 12,
//                                                 fontWeight: FontWeight.bold,
//                                               ),
//                                             ),
//                                             if (!isSelectionMode)
//                                               Container(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                       horizontal: 10,
//                                                       vertical: 6,
//                                                     ),
//                                                 decoration: BoxDecoration(
//                                                   borderRadius:
//                                                       BorderRadius.circular(15),
//                                                   color: Colors.black,
//                                                 ),
//                                                 child: const Text(
//                                                   'Book',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 10,
//                                                   ),
//                                                 ),
//                                               ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                   ],
//                 ),
//               ),
//
//               // --- زر المقارنة السفلي العائم (يظهر عند تحديد سيارتين) ---
//               if (isSelectionMode)
//                 Positioned(
//                   bottom: 20,
//                   left: 20,
//                   right: 20,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 12,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF1A1A1A),
//                       borderRadius: BorderRadius.circular(30),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.black26,
//                           blurRadius: 10,
//                           offset: Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           '${selectedCars.length} cars selected',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Row(
//                           children: [
//                             TextButton(
//                               onPressed: () {
//                                 setState(() {
//                                   selectedCars.clear();
//                                   isSelectionMode = false;
//                                 });
//                               },
//                               child: const Text(
//                                 'Cancel',
//                                 style: TextStyle(color: Colors.grey),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.white,
//                                 foregroundColor: Colors.black,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                               ),
//                               onPressed: selectedCars.length == 2
//                                   ? () {
//                                       Navigator.of(context).push(
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               CompareModelsScreen(
//                                                 car1: selectedCars[0],
//                                                 car2: selectedCars[1],
//                                               ),
//                                         ),
//                                       );
//                                     }
//                                   : null, // معطل إذا لم يتم اختيار سيارتين
//                               child: const Text(
//                                 'Compare Now',
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hugeicons/hugeicons.dart';

import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/cubit/search_cubit.dart';
import 'package:car_store/model/rental_car.dart';
import '../widget/custom_text_field.dart';
import 'compare_models_screen.dart';
import 'details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: BlocBuilder<StoreCubit, StoreState>(
              builder: (context, state) {
                if (state is RentalCarLoaded) {
                  return BlocProvider(
                    create: (_) => SearchCubit(state.cars),
                    child: const SearchBody(),
                  );
                } else if (state is RentalCarLoading) {
                  return const Center(child: CircularProgressIndicator(color: Colors.black));
                }
                return const Center(child: Text('لا يوجد بيانات'));
              },
            ),
          ),
        ),
      ),
    );
  }
}

class SearchBody extends StatefulWidget {
  const SearchBody({super.key});

  @override
  State<SearchBody> createState() => _SearchBodyState();
}

class _SearchBodyState extends State<SearchBody> {
  final List<Map<String, String>> brands = [
    {'path': 'assets/images/All.png', 'nameBrand': 'All'},
    {'path': 'assets/images/Ferarri.png', 'nameBrand': 'Ferrari'},
    {'path': 'assets/images/Tesla.png', 'nameBrand': 'Tesla'},
    {'path': 'assets/images/BMW.png', 'nameBrand': 'BMW'},
    {'path': 'assets/images/Lamborghini.png', 'nameBrand': 'Lamborghini'},
  ];

  int currentIndex = 0;
  final TextEditingController searchController = TextEditingController();

  // إدارة حالة التحديد والمقارنة العامة للواجهة
  bool isSelectionMode = false;
  List<RentalCar> selectedCars = [];

  // خيارات الفلترة الافتراضية
  String selectedTransmission = 'All';
  double maxPrice = 500.0;

  void _toggleSelection(RentalCar car) {
    setState(() {
      if (selectedCars.contains(car)) {
        selectedCars.remove(car);
        if (selectedCars.isEmpty) isSelectionMode = false;
      } else {
        if (selectedCars.length < 2) {
          selectedCars.add(car);
        } else {
          selectedCars.removeAt(0);
          selectedCars.add(car);
        }
      }
    });
  }

  // ميزة تصفية البيانات محلياً بناءً على خيارات الفلتر والبحث
  List<RentalCar> _applyFilters(List<RentalCar> cars) {
    return cars.where((car) {
      final matchesTransmission = selectedTransmission == 'All' ||
          car.brand.toLowerCase().contains(selectedTransmission.toLowerCase()); // مواءمة بحسب الحقول المتوفرة لديك
      final matchesPrice = car.price <= maxPrice;
      return matchesTransmission && matchesPrice;
    }).toList();
  }

  // إظهار نافذة الفلتر السفلية الاحترافية
  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter Options',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Transmission', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: ['All', 'Automatic', 'Manual'].map((type) {
                      final isSelected = selectedTransmission == type;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(type),
                          selected: isSelected,
                          selectedColor: Colors.black,
                          labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                          onSelected: (bool selected) {
                            setModalState(() => selectedTransmission = type);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Max Price per Day: \$${maxPrice.round()}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: maxPrice,
                    min: 50,
                    max: 1000,
                    activeColor: Colors.black,
                    inactiveColor: Colors.grey[200],
                    onChanged: (value) {
                      setModalState(() => maxPrice = value);
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        setState(() {});
                        Navigator.pop(context);
                      },
                      child: const Text('Apply Filters', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        List<RentalCar> searchResult = [];
        if (state is SearchLoaded) {
          searchResult = state.result;
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    // تم تبديلها بـ الوجت المخصصة أو استخدام المتاح لديك
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text('Search', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: CustomTextField(
                              onChanged: (value) {
                                BlocProvider.of<SearchCubit>(context).search(value);
                              },
                              obSecureText: false,
                              text: 'Search for your dream car...',
                              iconPrefix: Icons.search_sharp,
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        GestureDetector(
                          onTap: _showFilterBottomSheet,
                          child: const CircleAvatar(
                            backgroundColor: Colors.grey,
                            radius: 25,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 24,
                              child: Icon(Icons.tune_sharp, color: Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildBrandsList(),
                    const SizedBox(height: 10),

                    // عرض الشاشة الافتراضية أو شاشة نتائج البحث مع تمرير خصائص التحديد والمقارنة
                    searchController.text.isEmpty && searchResult.isEmpty
                        ? DefaultSearchScreen(
                      isSelectionMode: isSelectionMode,
                      selectedCars: selectedCars,
                      onCarTap: (car) {
                        if (isSelectionMode) {
                          _toggleSelection(car);
                        } else {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailsScreen(list: car)));
                        }
                      },
                      onCarLongPress: (car) {
                        if (!isSelectionMode) {
                          setState(() {
                            isSelectionMode = true;
                            _toggleSelection(car);
                          });
                        }
                      },
                    )
                        : _buildCarsGrid(_applyFilters(searchResult)),
                  ],
                ),
              ),
              if (isSelectionMode) _buildCompareBottomBar(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBrandsList() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: brands.length,
        itemBuilder: (BuildContext context, int index) {
          final isBrandSelected = currentIndex == index;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: GestureDetector(
              onTap: () => setState(() => currentIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isBrandSelected ? Colors.black87 : Colors.grey[300]!,
                    width: isBrandSelected ? 2.0 : 1.0,
                  ),
                  color: isBrandSelected ? Colors.grey[100] : Colors.transparent,
                ),
                child: Row(
                  children: [
                    Image.asset(brands[index]['path']!, width: 35, height: 35),
                    const SizedBox(width: 6),
                    Text(
                      brands[index]['nameBrand']!,
                      style: TextStyle(fontWeight: isBrandSelected ? FontWeight.bold : FontWeight.normal),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCarsGrid(List<RentalCar> cars) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cars.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 260,
      ),
      itemBuilder: (context, index) {
        final car = cars[index];
        final isSelected = selectedCars.contains(car);

        return CarCardComponent(
          car: car,
          isSelected: isSelected,
          isSelectionMode: isSelectionMode,
          onTap: () {
            if (isSelectionMode) {
              _toggleSelection(car);
            } else {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailsScreen(list: car)));
            }
          },
          onLongPress: () {
            if (!isSelectionMode) {
              setState(() {
                isSelectionMode = true;
                _toggleSelection(car);
              });
            }
          },
        );
      },
    );
  }

  Widget _buildCompareBottomBar() {
    return Positioned(
      bottom: 20,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${selectedCars.length} cars selected',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                TextButton(
                  onPressed: () => setState(() {
                    selectedCars.clear();
                    isSelectionMode = false;
                  }),
                  child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: selectedCars.length == 2
                      ? () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => CompareModelsScreen(
                          car1: selectedCars[0],
                          car2: selectedCars[1],
                        ),
                      ),
                    );
                  }
                      : null,
                  child: const Text('Compare Now', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class DefaultSearchScreen extends StatelessWidget {
  final bool isSelectionMode;
  final List<RentalCar> selectedCars;
  final Function(RentalCar) onCarTap;
  final Function(RentalCar) onCarLongPress;

  const DefaultSearchScreen({
    super.key,
    required this.isSelectionMode,
    required this.selectedCars,
    required this.onCarTap,
    required this.onCarLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recommend For You to Rent', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text('View All', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 12),
          BlocBuilder<StoreCubit, StoreState>(
            builder: (context, state) {
              if (state is RentalCarLoading) {
                return const Center(child: CircularProgressIndicator(color: Colors.black));
              } else if (state is RentalCarLoaded) {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.cars.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 260,
                  ),
                  itemBuilder: (context, index) {
                    final car = state.cars[state.cars.length - index - 1];
                    final isSelected = selectedCars.contains(car);

                    return CarCardComponent(
                      car: car,
                      isSelected: isSelected,
                      isSelectionMode: isSelectionMode,
                      onTap: () => onCarTap(car),
                      onLongPress: () => onCarLongPress(car),
                    );
                  },
                );
              }
              return const Center(child: Text('Failed to load recommended data'));
            },
          ),
        ],
      ),
    );
  }
}

// الكارت المنفصل والنظيف القابل لإعادة الاستخدام في أي مكان بالتطبيق
class CarCardComponent extends StatelessWidget {
  final RentalCar car;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const CarCardComponent({
    super.key,
    required this.car,
    required this.isSelected,
    required this.isSelectionMode,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.black87 : Colors.transparent,
            width: 2.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Center(
                    child: CachedNetworkImage(
                      placeholder: (context, url) => const CircularProgressIndicator(color: Colors.black),
                      imageUrl: car.imageUrl[0],
                      width: 120,
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: isSelected ? Colors.black : Colors.white60,
                      child: HugeIcon(
                        icon: isSelectionMode
                            ? (isSelected ? HugeIcons.strokeRoundedLinkCircle : HugeIcons.strokeRoundedCircle)
                            : HugeIcons.strokeRoundedFavourite,
                        color: isSelected ? Colors.white : Colors.black,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(car.brand, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Text('5.0', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  const SizedBox(width: 2),
                  const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                  const Spacer(),
                  HugeIcon(icon: HugeIcons.strokeRoundedLocation01, color: Colors.grey, size: 12),
                  const SizedBox(width: 2),
                  Text(car.location, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(' \$${car.price}/day', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  if (!isSelectionMode)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: Colors.black),
                      child: const Text('Book', style: TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
