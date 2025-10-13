import 'package:flutter/material.dart';

class Elvetedbt extends StatelessWidget {
  const Elvetedbt({super.key,required this.size,required this.buttonText});

  final String buttonText;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      height: size.height * 0.08,
      width: size.width * 0.46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Center(
        child: Text(
          buttonText,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
