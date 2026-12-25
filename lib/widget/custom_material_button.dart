import 'package:flutter/material.dart';

class CustomMaterialButton extends StatelessWidget {
  const CustomMaterialButton({
    super.key, required this.onPressed, required this.text, required this.color, required this.colorText, required this.isLoading,
  });
  final void Function()? onPressed;
  final String text;
  final Color colorText;
  final Color? color;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: color,
        border: BoxBorder.all(color: Colors.black, width: 1),
      ),
      height: 50,
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        child: isLoading ? CircularProgressIndicator(color: Colors.white,) : Text(
          text,
          style: TextStyle(
            color: colorText,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}