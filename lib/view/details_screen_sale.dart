import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_store/cubit/sale_cubit.dart';
import 'package:car_store/view/booking_screen.dart';
import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/view/reviews_screen.dart';
import 'package:car_store/widget/custom_material_button.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../model/rental_car.dart';
import '../model/sale_car.dart';

class DetailsScreenSale extends StatefulWidget {
  const DetailsScreenSale({super.key, required this.list});

  final SaleCar list;

  @override
  State<DetailsScreenSale> createState() => _DetailsScreenSaleState();
}

class _DetailsScreenSaleState extends State<DetailsScreenSale> {
  int currentIndex = 0;

  // final List<String> imgList = [
  //   'assets/images/Tesla Modle S.png',
  //   'assets/images/p car w.png',
  //   'assets/images/Nearby.png',
  // ];

  final List<Map<String, dynamic>> features = [
    {
      'icon': HugeIcon(
        icon: HugeIcons.strokeRoundedSofaSingle,
        color: Colors.grey,
      ),
      'name': 'Capacity',
      'detail': '5 Seats',
    },
    {
      'icon': HugeIcon(
        icon: HugeIcons.strokeRoundedConnect,
        color: Colors.grey,
      ),
      'name': 'Engine Out',
      'detail': '450 HP',
    },
    {
      'icon': HugeIcon(
        icon: HugeIcons.strokeRoundedDashboardSpeed01,
        color: Colors.grey,
      ),
      'name': 'Max Speed',
      'detail': '261km/h',
    },
    {
      'icon': HugeIcon(
        icon: HugeIcons.strokeRoundedSteering,
        color: Colors.grey,
      ),
      'name': 'Advance',
      'detail': "Autopilot",
    },
    {
      'icon': HugeIcon(icon: HugeIcons.strokeRoundedFlash, color: Colors.grey),
      'name': 'Single Charge',
      'detail': '502 Miles',
    },
    {
      'icon': HugeIcon(
        icon: HugeIcons.strokeRoundedLocation01,
        color: Colors.grey,
      ),
      'name': 'Location',
      'detail': 'homs',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Column(
                  children: [
                    CustomAppBar(text: 'Car Details'),
                    CarouselSlider(
                      items: widget.list.imageUrl.map((item) {
                        return CachedNetworkImage(
                          imageUrl: item,
                          placeholder: (context, url) =>
                              Center(
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                ),
                              ),
                        );
                      }).toList(),
                      options: CarouselOptions(
                        height: 210,
                        viewportFraction: 1.0,
                        enableInfiniteScroll: false,
                        onPageChanged: (index, reason) {
                          setState(() {
                            currentIndex = index;
                          });
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: widget.list.imageUrl
                          .asMap()
                          .entries
                          .map((entry,) {
                        return Container(
                          width: 8,
                          height: 8,
                          margin: EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 4.0,
                          ),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == entry.key
                                ? Colors.black
                                : Colors.grey[400],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4.0,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(25.0),
                      topLeft: Radius.circular(25.0),
                    ),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        offset: Offset(3, 0),
                        blurRadius: 7,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.list.brand,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 275,
                                child: Text(
                                  'A large car sold at a reasonable price.',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        '5.0',
                                        style: TextStyle(
                                          fontSize: 15,
                                          // color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 2),
                                      Icon(
                                        Icons.star_rounded,
                                        color: Colors.amber[800],
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '(100+Reviews)',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Divider(),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage(
                                      'assets/images/Girl.jpg',
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    'Hela Quintin',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.verified_rounded,
                                    color: Colors.blue,
                                    size: 14,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1,
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCall02,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1,
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIcons.strokeRoundedMessage02,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Car features',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Wrap(
                              // crossAxisAlignment: WrapCrossAlignment.start,
                              // alignment: WrapAlignment.center,
                              // runAlignment: WrapAlignment.center,
                              spacing: 10,
                              runSpacing: 10,
                              children: features.map((feature) {
                                return Container(
                                  width: 110,
                                  height: 110,
                                  padding: EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.grey[200],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: feature['icon'],
                                      ),
                                      SizedBox(height: 18),
                                      Text(
                                        feature['name'],
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        feature['detail'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Review (125)',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => ReviewsScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'See All',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            height: 110,
                            child: ListView.builder(
                              itemCount: 10,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  width: 240,
                                  margin: EdgeInsets.all(6),
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.white,
                                    border: BoxBorder.all(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 15,
                                                backgroundImage: AssetImage(
                                                  'assets/images/Girl3.jpg',
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                'Hela Quintin',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                '5.0 ',
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  // color: Colors.grey,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Icon(
                                                Icons.star_rounded,
                                                color: Colors.amber[800],
                                                size: 18,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 5),
                                      SizedBox(
                                        width: double.infinity,
                                        child: Text(
                                          'A large car sold at a reasonable price.',
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          CustomMaterialButton(
                            isLoading: false,
                            onPressed: () {
                              // Navigator.of(context).push(
                              //   MaterialPageRoute(
                              //     builder: (context) => BookingScreen(),
                              //   ),
                              // );
                            },
                            text: 'Pay Now',
                            colorText: Colors.white,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
}
