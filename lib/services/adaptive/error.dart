import 'package:flutter/material.dart';

void showerror({required String errormessage, required BuildContext context}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        errormessage,
        style: const TextStyle(color: Colors.green),
      ),
    ),
  );
}
