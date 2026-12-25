import 'package:car_store/view/notification_screen.dart';
import 'package:car_store/widget/custom_material_button.dart';
import 'package:car_store/widget/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  bool isSwitched = false;
  int currentIndexGen = 0;
  int currentIndexRental = 0;
  List<Map<String, dynamic>> gen = [
    {'icon': HugeIcons.strokeRoundedMale02, 'name': 'Male'},
    {'icon': HugeIcons.strokeRoundedFemale02, 'name': 'Female'},
  ];

  List<String> rental = ['Hour', 'Day', 'Weekly', 'Monthly'];

  DateTimeRange? selectedRange;
  DateTimeRange dateRange = DateTimeRange(
    start: DateTime.now(),
    end: DateTime.now().add(Duration(days: 3)),
  );

  DateTime? pickUpDateTime;
  DateTime? returnDateTime;

  Future<void> selectDateTime(BuildContext context) async {
    final DateTimeRange<DateTime>? pickedDate = await showDateRangePicker(
      context: context,
      initialDateRange: selectedRange ?? dateRange,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.black,
              onPrimary: Colors.white,
              onSurface: Colors.black,
              secondary: Colors.grey.shade300,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Colors.black),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      final TimeOfDay? startTime = await showTimePicker(
        context: context,
        helpText: 'Rental Time',
        initialTime: TimeOfDay.fromDateTime(pickedDate.start),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: Colors.black,
                onPrimary: Colors.white,
                onSurface: Colors.black,
                secondary: Colors.grey.shade300,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
              ),
            ),
            child: child!,
          );
        },
      );

      final TimeOfDay? endTime = await showTimePicker(
        context: context,
        helpText: 'Return Time',
        initialTime: TimeOfDay.fromDateTime(pickedDate.end),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: Colors.black,
                onPrimary: Colors.white,
                onSurface: Colors.black,
                secondary: Colors.grey.shade300,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
              ),
            ),
            child: child!,
          );
        },
      );
      if (startTime != null && endTime != null) {
        setState(() {
          final DateTime startDateTime = DateTime(
            pickedDate.start.year,
            pickedDate.start.month,
            pickedDate.start.day,
            startTime.hour,
            startTime.minute,
          );
          final DateTime endDateTime = DateTime(
            pickedDate.end.year,
            pickedDate.end.month,
            pickedDate.end.day,
            endTime.hour,
            endTime.minute,
          );
          selectedRange = DateTimeRange(start: startDateTime, end: endDateTime);
        });
      }
    }
  }

  String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) {
      return "Select date & time";
    } else {
      return "${dateTime.day}/${dateTime.month}/${dateTime.year}  "
          "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.month.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(text: 'Booking Details'),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey[50],
                              border: BoxBorder.all(color: Colors.grey),
                            ),
                            child: ListTile(
                              title: Text(
                                'Book with driver',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                "Don't have a driver? book with driver.",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              trailing: Switch(
                                inactiveThumbColor: Colors.grey[400],
                                inactiveTrackColor: Colors.grey,
                                trackOutlineColor: WidgetStateProperty.all(
                                  Colors.grey,
                                ),
                                activeColor: Colors.white,
                                activeTrackColor: Colors.black,
                                trackColor: WidgetStateProperty.all(
                                  Colors.black,
                                ),
                                value: isSwitched,
                                onChanged: (value) {
                                  isSwitched = value;
                                  setState(() {});
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          CustomTextField(
                            obSecureText: false,
                            text: 'Full Name',
                            iconPrefix: HugeIcons.strokeRoundedUser,
                          ),
                          SizedBox(height: 20),
                          CustomTextField(
                            obSecureText: false,
                            text: 'Email Address',
                            iconPrefix: HugeIcons.strokeRoundedMail01,
                            type: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 20),
                          CustomTextField(
                            obSecureText: false,
                            text: 'Connect',
                            iconPrefix: HugeIcons.strokeRoundedCall02,
                            type: TextInputType.phone,
                          ),
                          SizedBox(height: 30),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gender',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ...List.generate(
                                gen.length,
                                (index) => GestureDetector(
                                  onTap: () {
                                    currentIndexGen = index;
                                    setState(() {});
                                  },
                                  child: Container(
                                    margin: EdgeInsets.all(16),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: currentIndexGen == index
                                          ? Colors.black
                                          : Colors.white,
                                      border: BoxBorder.all(
                                        color: Colors.black,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        HugeIcon(
                                          icon: gen[index]['icon'],
                                          color: currentIndexGen == index
                                              ? Colors.white
                                              : Colors.grey,
                                        ),
                                        Text(
                                          gen[index]['name'],
                                          style: TextStyle(
                                            color: currentIndexGen == index
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Rental Date & Time',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ...List.generate(
                                rental.length,
                                (index) => GestureDetector(
                                  onTap: () {
                                    currentIndexRental = index;
                                    setState(() {});
                                  },
                                  child: Container(
                                    margin: EdgeInsets.all(8),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: currentIndexRental == index
                                          ? Colors.black
                                          : Colors.white,
                                      border: BoxBorder.all(
                                        color: Colors.black,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Text(
                                      rental[index],
                                      style: TextStyle(
                                        color: currentIndexRental == index
                                            ? Colors.white
                                            : Colors.grey,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      selectDateTime(context);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          HugeIcon(
                                            icon: HugeIcons
                                                .strokeRoundedCalendar02,
                                            color: Colors.grey,
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              selectedRange == null
                                                  ? 'Select Date & Time'
                                                  : '${selectedRange!.start.day}/${selectedRange!.start.month}/${selectedRange!.start.year}'
                                                        ' ${selectedRange!.start.hour.toString().padLeft(2, '0')}:${selectedRange!.start.minute.toString().padLeft(2, '0')}',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 12,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      selectDateTime(context);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          HugeIcon(
                                            icon: HugeIcons
                                                .strokeRoundedCalendar02,
                                            color: Colors.grey,
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              selectedRange == null
                                                  ? 'Select Date & Time'
                                                  : '${selectedRange!.end.day}/${selectedRange!.end.month}/${selectedRange!.end.year}'
                                                  ' ${selectedRange!.end.hour.toString().padLeft(2, '0')}:${selectedRange!.end.minute.toString().padLeft(2, '0')}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Car Location',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 10),
                          CustomTextField(
                            obSecureText: false,
                            text: 'Homs, Dablan',
                            iconPrefix: HugeIcons.strokeRoundedLocation01,
                            type: TextInputType.streetAddress,
                          ),
                          SizedBox(height: 20),
                          CustomMaterialButton(
                            onPressed: () {},
                            text: 'Pay Now',
                            color: Colors.black,
                            colorText: Colors.white, isLoading: false,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
