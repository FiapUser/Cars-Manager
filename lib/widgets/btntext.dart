import 'package:flutter/material.dart';
Widget btnText(BuildContext context, String text, VoidCallback function) {
    return TextButton(
      onPressed: function,
      child: Text(text),
    );
}
