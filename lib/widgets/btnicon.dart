import 'package:flutter/material.dart';
Widget btnIcon(BuildContext context, VoidCallback function, IconData icons) {
  return IconButton(
    onPressed: function,
    icon: Icon(
      icons,
      color: Colors.cyan[300],
    ),
  );
}
