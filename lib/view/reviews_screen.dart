import 'package:car_store/view/notification_screen.dart';
import 'package:flutter/material.dart';

import '../widget/custom_material_button.dart';
import 'booking_screen.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 8.0,
          ),
          child: Column(
            children: [
              CustomAppBar(text: 'Reviews'),
              SizedBox(height: 10,),
              Row(
                children: [
                  Icon(Icons.star_rounded,
                  color: Colors.amber[800],
                    size: 35,
                  ),
                  SizedBox(width: 2,),
                  Text('5.0 Reviews (125)',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 16
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(6),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey[100],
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
                                    radius: 18,
                                    backgroundImage: AssetImage(
                                      'assets/images/Girl3.jpg',
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Hela Quintin',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Today',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              ...List.generate(5, (index) => Icon(Icons.star_rounded, color: Colors.amber[800],),),
                            ],
                          ),
                          SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: Text(
                              'The rental car was clean, reliable,'
                                  'and the service was quick and efficient.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },),
              ),
              CustomMaterialButton(
                isLoading: false,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => BookingScreen(),
                    ),
                  );
                },
                text: 'Book Now',
                colorText: Colors.white,
                color: Colors.black,
              )
            ],
          ),
        ),
      ),
    );
  }
}
