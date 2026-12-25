import 'package:car_store/view/home_screen.dart';
import 'package:car_store/view/message_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../view/favorites_screen.dart';
import '../view/notification_screen.dart';
import '../view/profile_screen.dart';
import '../view/search_screen.dart';

class BottomNavBarWidget extends StatefulWidget {
  const BottomNavBarWidget({super.key});

  @override
  State<BottomNavBarWidget> createState() => _BottomNavBarWidgetState();
}

// List<HugeIcon> icon = [
//   HugeIcon(icon: HugeIcons.strokeRoundedHome01, color: Colors.white),
//   HugeIcon(icon: HugeIcons.strokeRoundedSearch01, color: Colors.white),
//   HugeIcon(icon: HugeIcons.strokeRoundedMessage01, color: Colors.white),
//   HugeIcon(icon: HugeIcons.strokeRoundedNotification01, color: Colors.white),
//   HugeIcon(icon: HugeIcons.strokeRoundedProfile, color: Colors.white),
// ];

// bool isSelected = false;

class _BottomNavBarWidgetState extends State<BottomNavBarWidget> {
  int currentIndex = 0;
  List<Widget> screen = [
    HomeScreen(),
    SearchScreen(),
    NotificationScreen(),
    FavoritesScreen(),
    ProfileScreen(),


  ];

  Color colorSelected = Colors.white;
  Color colorUnSelected = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: screen[currentIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 2.0),
        child: Container(
          // color: Colors.black,
          margin: EdgeInsets.only(bottom: 18),
          // padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(25),
          ),
          child: SalomonBottomBar(
            // selectedColorOpacity: 20,
            // selectedItemColor: Colors.white,
            unselectedItemColor: Colors.green,
            // margin: EdgeInsets.all(0),
            backgroundColor: Colors.transparent,
            items: [
              SalomonBottomBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedHome01,
                  color: currentIndex == 0 ? Colors.white : Colors.grey,
                ),
                title: Container(),
              ),
              SalomonBottomBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedSearch01,
                  color: currentIndex == 1 ? Colors.white : Colors.grey,
                ),
                title: Container(),
              ),
              SalomonBottomBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedNotification02,
                  color: currentIndex == 2 ? Colors.white : Colors.grey,
                ),
                title: Container(),
              ),
              SalomonBottomBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedFavourite,
                  color: currentIndex == 3 ? Colors.white : Colors.grey,
                ),
                title: Container(),
              ),

              SalomonBottomBarItem(
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedUser,
                  color: currentIndex == 4 ? Colors.white : Colors.grey,
                ),
                title: Container(),
              ),


            ],
            currentIndex: currentIndex,
            onTap: (index){
              currentIndex = index;
              setState(() {

              });
            },
          ),
          // child: BottomNavigationBar(
          //    selectedIconTheme: IconThemeData(
          //     color: Colors.white,
          //   ),
          //   showSelectedLabels: false,
          //   showUnselectedLabels: false,
          //   backgroundColor: Colors.transparent,
          //   selectedItemColor: Colors.white,
          //   unselectedItemColor: Colors.grey,
          //   currentIndex: currentIndex,
          //   onTap: (index){
          //
          //     setState(() {
          //       currentIndex = index;
          //     });
          //   },
          //   items: [
          //     BottomNavigationBarItem(
          //
          //       backgroundColor: Colors.transparent,
          //       icon: HugeIcon(
          //         icon: HugeIcons.strokeRoundedHome01,
          //         color: Colors.white,
          //       ),
          //       label: '',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: HugeIcon(
          //         icon: HugeIcons.strokeRoundedSearch01,
          //         color: Colors.grey,
          //       ),
          //       label: '',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: HugeIcon(
          //         icon: HugeIcons.strokeRoundedMessage01,
          //         color: Colors.grey,
          //       ),
          //       label: '',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: HugeIcon(
          //         icon: HugeIcons.strokeRoundedNotification02,
          //         color: Colors.grey,
          //       ),
          //       label: '',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: HugeIcon(
          //         icon: HugeIcons.strokeRoundedUser,
          //         color: Colors.grey,
          //       ),
          //       label: '',
          //     ),
          //   ],
          // ),
          // child: Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     ...List.generate(
          //       icon.length,
          //           (index) => GestureDetector(
          //         onTap: () {
          //           index = currentIndex;
          //           setState(() {
          //           });
          //         },
          //         child: icon[index],
          //       ),
          //     ),
          //   ],
          // ),
        ),
      ),
    );
  }
}
