  import 'package:flutter/material.dart';

  class CustomButtonIcon extends StatelessWidget {
    const CustomButtonIcon({
      super.key,
      this.onPressed,
      required this.text,
      required this.colorText,
      this.color, required  this.image,
    });

    final void Function()? onPressed;
    final String text;
    final Color colorText;
    final Color? color;
    final dynamic image;

    @override
    Widget build(BuildContext context) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: color,
          border: BoxBorder.all(color: Colors.black, width: 0.5),
        ),
        height: 40,
        width: double.infinity,
        child: MaterialButton(
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: image,
              ),
              SizedBox(width: 3,),
              Text(
                text,
                style: TextStyle(
                  color: colorText,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
