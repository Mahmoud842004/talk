import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/services/providers.dart';

class LeadingArrow extends StatelessWidget {
  const LeadingArrow({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        Provider.of<HideNavigationBar>(context, listen: false).change(false);
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.adaptive.arrow_back,
        color: Colors.green,
      ),
    );
  }
}
