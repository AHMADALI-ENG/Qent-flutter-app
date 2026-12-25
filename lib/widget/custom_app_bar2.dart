
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAppBar2 extends StatelessWidget {
  const CustomAppBar2({super.key, required this.text});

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
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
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
