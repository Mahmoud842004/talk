import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/services/auth.dart';

class Logoutbuttom extends StatelessWidget {
  const Logoutbuttom({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await AppAuth().logout(context: context);
        Navigator.of(context).pop();
      },
      child: Text(
        'Log out',
        style: GoogleFonts.merriweather(
          color: Colors.red,
          fontSize: 20,
        ),
      ),
    );
  }
}
