import 'package:flutter/material.dart';

mySnackbar(String message, context, Color color) {
  final snackbar = SnackBar(
    content: Text(
      message,
      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
    ),
    duration: const Duration(seconds: 2),
    backgroundColor: color,
    behavior: SnackBarBehavior.floating,
  );
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(snackbar);
}
