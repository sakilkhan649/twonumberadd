import 'package:flutter/material.dart';

class Coustomtextfield extends StatelessWidget {
  Coustomtextfield({
    super.key,
    required this.sizev,
    required this.editingController,
  });

  final Size sizev;
  final TextEditingController editingController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      height: sizev.height * 0.08,
      width: sizev.width * 0.46,
      child: TextField(
        controller: editingController,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: "0",
          hintStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
