import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:car_store/DioHelper.dart';
import 'package:car_store/core/api/dio_consumer.dart';
import 'package:car_store/cubit/store_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';

import '../widget/custom_app_bar2.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<HugeIcon> icon = [
    HugeIcon(
      icon: HugeIcons.strokeRoundedCheckmarkBadge03,
      color: Colors.black,
    ),
    HugeIcon(icon: HugeIcons.strokeRoundedReceiptDollar, color: Colors.black),
    HugeIcon(icon: HugeIcons.strokeRoundedTimeQuarter, color: Colors.black),
    HugeIcon(
      icon: HugeIcons.strokeRoundedInformationDiamond,
      color: Colors.black,
    ),
    HugeIcon(icon: HugeIcons.strokeRoundedFileRemove, color: Colors.black),
    HugeIcon(icon: HugeIcons.strokeRoundedCouponPercent, color: Colors.black),
    HugeIcon(
      icon: HugeIcons.strokeRoundedCheckmarkBadge03,
      color: Colors.black,
    ),
    HugeIcon(icon: HugeIcons.strokeRoundedReceiptDollar, color: Colors.black),
    HugeIcon(icon: HugeIcons.strokeRoundedTimeQuarter, color: Colors.black),
  ];

  bool isSelected = false;
  bool isRemoved = false;

  List<int> itemSelected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 4.0, right: 4.0, top: 8.0),
          child: Column(
            children: [
              CustomAppBar2(text: 'Notification'),
              isRemoved
                  ? Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            bottom: 16.0,
                            left: 24,
                            right: 24,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.grey[400],
                                radius: 71,
                                child: CircleAvatar(
                                  backgroundColor: Colors.grey[100],
                                  radius: 70,
                                  child: HugeIcon(
                                    icon: HugeIcons
                                        .strokeRoundedNotificationSnooze03,
                                    color: Colors.black54,
                                    size: 75,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'No Notifications',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                'Clutter Cleared Well Notify You When There Is Something New.',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Column(
                        children: [
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Today",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '2 Unread Notification',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          itemSelected.isEmpty
                              ? Container()
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        // InkWell(
                                        //   onTap: (){
                                        //     isSelected = !isSelected;
                                        //     // if(!isSelected){
                                        //     //   itemSelected.remove
                                        //     // }
                                        //     setState(() {
                                        //     });
                                        //   },
                                        //   child: Icon(isSelected ?
                                        //     Icons.check_box : Icons.check_box_outline_blank, color: Colors.black,),
                                        // ),
                                        SizedBox(width: 2),
                                        isSelected
                                            ? Text('All Selected')
                                            : Text(
                                                '${itemSelected.length} Selected',
                                              ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            AwesomeDialog(
                                              context: context,
                                              dialogType: DialogType.noHeader,
                                              customHeader: Icon(
                                                Icons.warning_rounded,
                                                color: Colors.red[700],
                                                size: 69,
                                              ),
                                              showCloseIcon: true,
                                              animType: AnimType.scale,
                                              title: 'Delete Notification',
                                              desc:
                                                  'Are you sure you want to delete your notification permanently?',
                                              btnCancelOnPress: () {},
                                              btnOkOnPress: () {
                                                isRemoved = true;
                                                setState(() {});
                                              },
                                              btnOkText: "Delete",
                                              btnCancelText: "Cancel",
                                              btnCancelColor: Colors.black,
                                              btnOkColor: Colors.grey,
                                            ).show();
                                          },
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundColor: Colors.black,
                                            child: CircleAvatar(
                                              radius: 15,
                                              backgroundColor: Colors.white,
                                              child: HugeIcon(
                                                icon: HugeIcons
                                                    .strokeRoundedDelete02,
                                                color: Colors.black,
                                                size: 22,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                          SizedBox(height: 10),
                          Expanded(
                            child: ListView.builder(
                              itemCount: icon.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      if (itemSelected.contains(index)) {
                                        itemSelected.remove(index);
                                        isSelected = false;
                                        setState(() {});
                                      } else {
                                        itemSelected.add(index);
                                        setState(() {});
                                      }
                                    },
                                    onLongPress: () {
                                      itemSelected.add(index);
                                      setState(() {});
                                    },
                                    child:
                                        itemSelected.contains(index) |
                                            isSelected
                                        ? Row(
                                            children: [
                                              HugeIcon(
                                                icon: HugeIcons
                                                    .strokeRoundedCheckmarkCircle03,
                                                color: Colors.black,
                                              ),
                                              Expanded(
                                                child: Card(
                                                  color: Colors.grey[100],
                                                  child: ListTile(
                                                    title: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'Car Booking Successful',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text(
                                                              '10:10am',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                            SizedBox(width: 3),
                                                            CircleAvatar(
                                                              backgroundColor:
                                                                  Colors.cyan,
                                                              radius: 3,
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    subtitle: Text(
                                                      'Your car is ready! check your email for the bookin and pickup instructions. Safe travels!',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                    leading: icon[index],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : Card(
                                            color: Colors.grey[100],
                                            child: ListTile(
                                              title: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    'Car Booking Successful',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        '10:10am',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                      SizedBox(width: 3),
                                                      // CircleAvatar(
                                                      //   backgroundColor:
                                                      //   Colors.cyan,
                                                      //   radius: 3,
                                                      // ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              subtitle: Text(
                                                'Your car is ready! check your email for the bookin and pickup instructions. Safe travels!',
                                                style: TextStyle(fontSize: 12),
                                              ),
                                              leading: icon[index],
                                            ),
                                          ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 21,
              child: GestureDetector(
                onTap: (){
                  Navigator.of(context).pop();
                },
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
                ),
              ),
            ),
            Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
            CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 21,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.more_horiz, color: Colors.black),
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Divider(),
      ],
    );
  }
}
