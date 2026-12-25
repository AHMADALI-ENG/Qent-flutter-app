import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField({
    super.key,
    required this.obSecureText,
    this.type,
    this.icon1,
    this.icon2,
    this.iconPrefix,
    this.controller,
    this.onChanged,
    required this.text,
  });

  late bool obSecureText;
  final TextInputType? type;
  final IconData? icon1;
  final IconData? icon2;
  final IconData? iconPrefix;
  final String text;
  final TextEditingController? controller;
  void Function(String)? onChanged;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: TextFormField(
        onChanged: widget.onChanged,
        controller: widget.controller,
        obscureText: widget.obSecureText,
        keyboardType: widget.type,
        cursorColor: Colors.grey,
        decoration: InputDecoration(
          prefixIcon: Icon(widget.iconPrefix,
          color: Colors.grey,),
          suffixIcon: IconButton(
            icon: Icon(widget.obSecureText ? widget.icon1 : widget.icon2),
            color: Colors.black,
            onPressed: () {
              widget.obSecureText = !widget.obSecureText;
              setState(() {});
            },
            iconSize: 20,
          ),
          hint: Text(widget.text, style: TextStyle(color: Colors.grey[600])),
          // labelText: 'Email/Phone Number',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black54, width: 0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black54, width: 0),
          ),
        ),
      ),
    );
  }
}
