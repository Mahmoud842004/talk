import 'package:country_codes/country_codes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/services/adaptive/adaptivebutton.dart';
import 'package:talk/services/auth.dart';

class LoginButton extends StatelessWidget {
  LoginButton({super.key, required this.controller});
  final TextEditingController controller;
  final code = CountryCodes.detailsForLocale().dialCode;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Positioned(
      left: width * 0.2,
      right: width * 0.2,
      bottom: height * 0.2,
      child: ClipRRect(
        borderRadius: const BorderRadius.all(
          Radius.circular(20),
        ),
        child: Adaptivebutton(
          onPressed: () async {
            String phonenumber = '+20${controller.text}';
            await AppAuth().signinwithphone(phonenumber, context);
          },
          color: Colors.green,
          child: Text(
            'Login',
            textAlign: TextAlign.center,
            style: GoogleFonts.merriweather(
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
