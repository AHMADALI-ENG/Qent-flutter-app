import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_store/cubit/sale_cubit.dart';
import 'package:car_store/cubit/store_cubit.dart';
import 'package:car_store/view/details_screen_sale.dart';
import 'package:car_store/widget/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:like_button/like_button.dart';

import 'add_car_screen.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> brands = [
    {'path': 'assets/images/Tesla.png', 'nameBrand': 'Tesla'},
    {'path': 'assets/images/BMW.png', 'nameBrand': 'BMW'},
    {'path': 'assets/images/Lamborghini.png', 'nameBrand': 'Lamborghini'},
    {'path': 'assets/images/Ferarri.png', 'nameBrand': 'Ferrari'},
  ];

  @override
  void initState() {
    super.initState();
    BlocProvider.of<StoreCubit>(context).fetchCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddCarScreen()));
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/LogoWhite.jpg',
                          width: 100,
                          height: 60,
                        ),
                        Row(
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.grey,
                                  radius: 20,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 19,
                                    child: HugeIcon(
                                      icon:
                                          HugeIcons.strokeRoundedNotification03,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: -2,
                                  right: -2,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black87,
                                    radius: 8,
                                    child: Center(
                                      child: Text(
                                        '2',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 10),
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                'assets/images/75683fd57261c2ae940abab762a6e0130b36b3a9.jpg',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Divider(),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: CustomTextField(
                              obSecureText: false,
                              text: 'Search',
                              iconPrefix: Icons.search_sharp,
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        CircleAvatar(
                          backgroundColor: Colors.grey,
                          radius: 25,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 24,
                            child: Icon(Icons.tune_sharp, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Brands",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 125,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 4,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 0.0,
                              ),
                              child: Column(
                                children: [
                                  Image.asset(
                                    brands[index]['path']!,
                                    width: 70,
                                    height: 70,
                                  ),
                                  Text(brands[index]['nameBrand']!),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 0),
                      blurRadius: 7,
                      spreadRadius: 4,
                      color: Colors.grey,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Best Cars For Rental',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'View All',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Available',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 220,
                        child: BlocBuilder<StoreCubit, StoreState>(
                          builder: (context, state) {
                            if (state is RentalCarLoading) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                ),
                              );
                            } else if (state is RentalCarLoaded) {
                              return ListView.builder(
                                itemCount: state.cars.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (BuildContext context, int index) {
                                  var car = state.cars[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              DetailsScreen(list: car),
                                        ),
                                      );
                                    },
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Container(
                                            width: 180,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[100],
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(20),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8.0,
                                                    vertical: 2.0,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Center(
                                                    child: CachedNetworkImage(
                                                      placeholder: (context, url) =>
                                                          CircularProgressIndicator(
                                                            color: Colors.black,
                                                          ),
                                                      imageUrl: car.imageUrl[0],
                                                      width: 130,
                                                      height: 130,
                                                    ),
                                                  ),
                                                  Text(
                                                    car.brand,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        '5.0',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                      SizedBox(width: 2),
                                                      Icon(
                                                        Icons.star_rounded,
                                                        color: Colors.amber,
                                                        size: 18,
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      HugeIcon(
                                                        icon: HugeIcons
                                                            .strokeRoundedLocation01,
                                                        color: Colors.grey,
                                                        size: 13,
                                                      ),
                                                      Text(
                                                        car.location,
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          HugeIcon(
                                                            icon: HugeIcons
                                                                .strokeRoundedSofaSingle,
                                                            color: Colors.grey,
                                                            size: 13,
                                                          ),
                                                          Text(
                                                            ' 5 Seats',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          HugeIcon(
                                                            icon: HugeIcons
                                                                .strokeRoundedDollarCircle,
                                                            color: Colors.grey,
                                                            size: 13,
                                                          ),
                                                          Text(
                                                            ' ${car.price}\$',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 10,
                                          right: 12,
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundColor: Colors.white60,
                                            child: LikeButton(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              size: 25,
                                              isLiked: car.isFavorite, // قراءة الحالة من موديل السيارة
                                              onTap: (isLiked) async {
                                                // 1. عكس الحالة محلية في كائن السيارة
                                                car.isFavorite = !isLiked;

                                                // 2. إرسال الطلب للباك إند في الخلفية بدون عمل emit للـ Bloc
                                                bool success = await context
                                                    .read<StoreCubit>()
                                                    .toggleFavoriteSilent(car.id, isLiked);

                                                // 3. إذا فشل الطلب في السيرفر، نعيد الحالة كما كانت
                                                if (!success) {
                                                  car.isFavorite = isLiked;
                                                  return isLiked;
                                                }

                                                return !isLiked; // إرجاع الحالة الجديدة للـ LikeButton
                                              },
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                },

                                // Stack(
                                //   children: [
                                //     Container(
                                //       width: 180,
                                //       decoration: BoxDecoration(
                                //         color: Colors.grey[100],
                                //         borderRadius: BorderRadius.all(
                                //           Radius.circular(20),
                                //         ),
                                //       ),
                                //       child: Padding(
                                //         padding: const EdgeInsets.symmetric(
                                //           horizontal: 8.0,
                                //           vertical: 2.0,
                                //         ),
                                //         child: Column(
                                //           crossAxisAlignment:
                                //               CrossAxisAlignment.start,
                                //           children: [
                                //             Image.asset(
                                //               'assets/images/p car w.png',
                                //               width: 130,
                                //               height: 130,
                                //             ),
                                //             Text(
                                //               'Ferrari-FF',
                                //               style: TextStyle(
                                //                 fontSize: 12,
                                //                 fontWeight: FontWeight.bold,
                                //               ),
                                //             ),
                                //             Row(
                                //               children: [
                                //                 Text(
                                //                   '5.0',
                                //                   style: TextStyle(
                                //                     fontSize: 12,
                                //                     color: Colors.grey,
                                //                   ),
                                //                 ),
                                //                 SizedBox(width: 2),
                                //                 Icon(
                                //                   Icons.star_rounded,
                                //                   color: Colors.amber,
                                //                   size: 18,
                                //                 ),
                                //               ],
                                //             ),
                                //             Row(
                                //               children: [
                                //                 HugeIcon(
                                //                   icon: HugeIcons
                                //                       .strokeRoundedLocation01,
                                //                   color: Colors.grey,
                                //                   size: 13,
                                //                 ),
                                //                 Text(
                                //                   ' Washington DC',
                                //                   style: TextStyle(
                                //                     fontSize: 12,
                                //                     color: Colors.grey,
                                //                   ),
                                //                 ),
                                //               ],
                                //             ),
                                //             Row(
                                //               mainAxisAlignment:
                                //                   MainAxisAlignment.spaceBetween,
                                //               children: [
                                //                 Row(
                                //                   children: [
                                //                     HugeIcon(
                                //                       icon: HugeIcons
                                //                           .strokeRoundedSofaSingle,
                                //                       color: Colors.grey,
                                //                       size: 13,
                                //                     ),
                                //                     Text(
                                //                       ' 4 Seats',
                                //                       style: TextStyle(
                                //                         fontSize: 12,
                                //                         color: Colors.grey,
                                //                       ),
                                //                     ),
                                //                   ],
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     HugeIcon(
                                //                       icon: HugeIcons
                                //                           .strokeRoundedDollarCircle,
                                //                       color: Colors.grey,
                                //                       size: 13,
                                //                     ),
                                //                     Text(
                                //                       ' 200\$/Day',
                                //                       style: TextStyle(
                                //                         fontSize: 12,
                                //                         color: Colors.black,
                                //                         fontWeight: FontWeight.bold,
                                //                       ),
                                //                     ),
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //     Positioned(
                                //       top: 5,
                                //       right: 5,
                                //       child: CircleAvatar(
                                //         radius: 16,
                                //         backgroundColor: Colors.white60,
                                //         child: HugeIcon(
                                //           icon: HugeIcons.strokeRoundedFavourite,
                                //           color: Colors.black,
                                //           size: 20,
                                //         ),
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // SizedBox(width: 8),
                              );
                            } else if (state is RentalCarFailure) {
                              Center(child: Text("Error: ${state.message}"));
                            }
                            return Center(child: Text('ooops!!!'));
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Best Car for Sale',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'View All',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 220,
                        child: BlocBuilder<SaleCubit, SaleState>(
                          builder: (context, state) {
                            if (state is SaleCarLoading) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                ),
                              );
                            } else if (state is SaleCarLoaded) {
                              return ListView.builder(
                                itemCount: state.cars.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (BuildContext context, int index) {
                                  var car = state.cars[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailsScreenSale(list: car),
                                        ),
                                      ).then((_){
                                        BlocProvider.of<SaleCubit>(context).fetchCarsSale();
                                      });
                                    },
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Container(
                                            width: 180,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[100],
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(20),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8.0,
                                                    vertical: 2.0,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Center(
                                                    child: CachedNetworkImage(
                                                      placeholder: (context, url) =>
                                                          CircularProgressIndicator(
                                                            color: Colors.black,
                                                          ),
                                                      imageUrl: car.imageUrl[0],
                                                      width: 130,
                                                      height: 130,
                                                    ),
                                                  ),
                                                  Text(
                                                    car.brand,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        '5.0',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                      SizedBox(width: 2),
                                                      Icon(
                                                        Icons.star_rounded,
                                                        color: Colors.amber,
                                                        size: 18,
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      HugeIcon(
                                                        icon: HugeIcons
                                                            .strokeRoundedLocation01,
                                                        color: Colors.grey,
                                                        size: 13,
                                                      ),
                                                      Text(
                                                        car.location,
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          HugeIcon(
                                                            icon: HugeIcons
                                                                .strokeRoundedSofaSingle,
                                                            color: Colors.grey,
                                                            size: 13,
                                                          ),
                                                          Text(
                                                            ' 5 Seats',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.grey,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          HugeIcon(
                                                            icon: HugeIcons
                                                                .strokeRoundedDollarCircle,
                                                            color: Colors.grey,
                                                            size: 13,
                                                          ),
                                                          Text(
                                                            ' ${car.price}\$',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 10,
                                          right: 12,
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundColor: Colors.white60,
                                            child: LikeButton(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              size: 25,
                                              isLiked: car.isFavorite, // قراءة الحالة من موديل السيارة
                                              onTap: (isLiked) async {
                                                // 1. عكس الحالة محلية في كائن السيارة
                                                car.isFavorite = !isLiked;

                                                // 2. إرسال الطلب للباك إند في الخلفية بدون عمل emit للـ Bloc
                                                bool success = await context
                                                    .read<StoreCubit>()
                                                    .toggleFavoriteSilent(car.id, isLiked);

                                                // 3. إذا فشل الطلب في السيرفر، نعيد الحالة كما كانت
                                                if (!success) {
                                                  car.isFavorite = isLiked;
                                                  return isLiked;
                                                }

                                                return !isLiked; // إرجاع الحالة الجديدة للـ LikeButton
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },

                                // Stack(
                                //   children: [
                                //     Container(
                                //       width: 180,
                                //       decoration: BoxDecoration(
                                //         color: Colors.grey[100],
                                //         borderRadius: BorderRadius.all(
                                //           Radius.circular(20),
                                //         ),
                                //       ),
                                //       child: Padding(
                                //         padding: const EdgeInsets.symmetric(
                                //           horizontal: 8.0,
                                //           vertical: 2.0,
                                //         ),
                                //         child: Column(
                                //           crossAxisAlignment:
                                //               CrossAxisAlignment.start,
                                //           children: [
                                //             Image.asset(
                                //               'assets/images/p car w.png',
                                //               width: 130,
                                //               height: 130,
                                //             ),
                                //             Text(
                                //               'Ferrari-FF',
                                //               style: TextStyle(
                                //                 fontSize: 12,
                                //                 fontWeight: FontWeight.bold,
                                //               ),
                                //             ),
                                //             Row(
                                //               children: [
                                //                 Text(
                                //                   '5.0',
                                //                   style: TextStyle(
                                //                     fontSize: 12,
                                //                     color: Colors.grey,
                                //                   ),
                                //                 ),
                                //                 SizedBox(width: 2),
                                //                 Icon(
                                //                   Icons.star_rounded,
                                //                   color: Colors.amber,
                                //                   size: 18,
                                //                 ),
                                //               ],
                                //             ),
                                //             Row(
                                //               children: [
                                //                 HugeIcon(
                                //                   icon: HugeIcons
                                //                       .strokeRoundedLocation01,
                                //                   color: Colors.grey,
                                //                   size: 13,
                                //                 ),
                                //                 Text(
                                //                   ' Washington DC',
                                //                   style: TextStyle(
                                //                     fontSize: 12,
                                //                     color: Colors.grey,
                                //                   ),
                                //                 ),
                                //               ],
                                //             ),
                                //             Row(
                                //               mainAxisAlignment:
                                //                   MainAxisAlignment.spaceBetween,
                                //               children: [
                                //                 Row(
                                //                   children: [
                                //                     HugeIcon(
                                //                       icon: HugeIcons
                                //                           .strokeRoundedSofaSingle,
                                //                       color: Colors.grey,
                                //                       size: 13,
                                //                     ),
                                //                     Text(
                                //                       ' 4 Seats',
                                //                       style: TextStyle(
                                //                         fontSize: 12,
                                //                         color: Colors.grey,
                                //                       ),
                                //                     ),
                                //                   ],
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     HugeIcon(
                                //                       icon: HugeIcons
                                //                           .strokeRoundedDollarCircle,
                                //                       color: Colors.grey,
                                //                       size: 13,
                                //                     ),
                                //                     Text(
                                //                       ' 200\$/Day',
                                //                       style: TextStyle(
                                //                         fontSize: 12,
                                //                         color: Colors.black,
                                //                         fontWeight: FontWeight.bold,
                                //                       ),
                                //                     ),
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //     Positioned(
                                //       top: 5,
                                //       right: 5,
                                //       child: CircleAvatar(
                                //         radius: 16,
                                //         backgroundColor: Colors.white60,
                                //         child: HugeIcon(
                                //           icon: HugeIcons.strokeRoundedFavourite,
                                //           color: Colors.black,
                                //           size: 20,
                                //         ),
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // SizedBox(width: 8),
                              );
                            } else if (state is SaleCarFailure) {
                              Center(child: Text("Error: ${state.message}"));
                            }
                            return Center(child: Text('hooooooof'));
                          },
                        ),
                      ),
                      // Container(
                      //   width: double.infinity,
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(18),
                      //     color: Colors.grey[100],
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(16.0),
                      //     child: Image.asset('assets/images/Nearby.png'),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
