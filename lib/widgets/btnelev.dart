import 'package:flutter/material.dart';

Widget btnElev(BuildContext context, String text, VoidCallback function) {
  return Padding(
    padding: EdgeInsetsGeometry.all(10),
    child: ElevatedButton(
      onPressed: function, 
      child: Text(text),
    ),
  );
}
