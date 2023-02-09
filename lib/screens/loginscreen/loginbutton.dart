import 'package:country_codes/country_codes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/services/adaptive and responsive/adaptivebutton.dart';
import 'package:talk/services/auth.dart';

class LoginButton extends StatelessWidget {
  LoginButton({super.key, required this.controller});
  final TextEditingController controller;
  final code = CountryCodes.detailsForLocale().dialCode;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Positioned(
      left: size.width * 0.2,
      right: size.width * 0.2,
      bottom: size.height * 0.2,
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
