import 'package:car_store/view/edit_profile_Screen.dart';
import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/view/support_screen.dart';
import 'package:car_store/widget/custom_app_bar2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import 'favorites_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  List<Map<String, dynamic>> itemGeneral = [
    {'icon': HugeIcons.strokeRoundedFavourite, 'name': 'Favorite Cars'},
    {'icon': HugeIcons.strokeRoundedRotateClockwise, 'name': 'Previous Rant'},
    {'icon': HugeIcons.strokeRoundedNotification03, 'name': 'Notification'},
    {
      'icon': HugeIcons.strokeRoundedConnect,
      'name': 'Connected to QENT Partnerships',
    },
  ];
  List<Map<String, dynamic>> itemSupport = [
    {'icon': HugeIcons.strokeRoundedSettings01, 'name': 'Settings'},
    {'icon': HugeIcons.strokeRoundedLanguageSquare, 'name': 'Languages'},
    {'icon': HugeIcons.strokeRoundedUserAdd01, 'name': 'Invite Friends'},
    {'icon': HugeIcons.strokeRoundedPolicy, 'name': 'Privacy policy'},
    {'icon': HugeIcons.strokeRoundedCustomerSupport, 'name': 'Help Support'},
    {'icon': HugeIcons.strokeRoundedLogout03, 'name': 'Log out'},
  ];
  List screens = [
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
    SupportScreen(),
  ];

  List generalScreens = [
    FavoritesScreen(),
    FavoritesScreen(),
    FavoritesScreen(),
    FavoritesScreen(),
    ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar2(text: 'Profile'),
              ListTile(
                leading: Stack(
                  alignment: AlignmentDirectional.bottomEnd,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        'assets/images/75683fd57261c2ae940abab762a6e0130b36b3a9.jpg',
                      ),
                      radius: 28,
                    ),

                    Positioned(
                      bottom: -1,
                      right: -5,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 12,
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.black,
                          size: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                title: Text(
                  'Ahmad Al Ali',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Ahmad@gmail.com'),
                trailing: InkWell(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => EditProfileScreen()));
                  },
                  child: Column(
                    children: [
                      // Icon(Icons.edit)
                      HugeIcon(
                        icon: HugeIcons.strokeRoundedEdit04,
                        color: Colors.grey,
                        size: 18,
                      ),
                      Text('Edit Profile'),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'General',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: itemGeneral.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GestureDetector(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => generalScreens[index]));
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.grey,
                            child: CircleAvatar(
                              radius: 17,
                              backgroundColor: Colors.white,
                              child: HugeIcon(
                                icon: itemGeneral[index]['icon'],
                                color: Colors.grey,
                                size: 20,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            itemGeneral[index]['name'],
                            style: TextStyle(fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              Text(
                'Support',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: itemSupport.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: GestureDetector(
                        onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => screens[index]));
                        },
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.grey,
                              child: CircleAvatar(
                                radius: 17,
                                backgroundColor: Colors.white,
                                child: HugeIcon(
                                  icon: itemSupport[index]['icon'],
                                  color: Colors.grey,
                                  size: 20,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              itemSupport[index]['name'],
                              style: TextStyle(fontSize: 17),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
