import 'package:flutter/material.dart';

SnackBar mySnackbar({required String message, bool isError = false}) {
  return SnackBar(
    content: Text(message, style: TextStyle(color: Colors.white)),
    backgroundColor: isError ? Colors.red[800] : Colors.green[800],
  );
}
