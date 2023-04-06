import 'package:flutter/material.dart';

class LeadingArrow extends StatelessWidget {
  const LeadingArrow({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.adaptive.arrow_back,
        color: Colors.green,
      ),
    );
  }
}
