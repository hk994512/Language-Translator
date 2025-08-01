import 'package:flutter/material.dart';

class UIHelpers {
  static text(
    String text, {
    double? fontSize,
    FontWeight? weight,
    Color? color,
  }) {
    return Text(
      text,
      style: TextStyle(fontSize: fontSize, fontWeight: weight, color: color),
    );
  }

  static field(
    TextEditingController controller,
    String text, {
    int maxLines = 4,
  }) {
    return TextField(
      maxLines: maxLines,
      controller: controller,
      decoration: InputDecoration(
        labelText: text,
        border: OutlineInputBorder(),
      ),
    );
  }
}
