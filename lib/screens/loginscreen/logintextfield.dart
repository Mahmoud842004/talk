
import 'package:country_codes/country_codes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginTextField extends StatefulWidget {
  const LoginTextField({super.key, required this.controller});
  final TextEditingController controller;

  @override
  State<LoginTextField> createState() => _LoginTextFieldState();
}

class _LoginTextFieldState extends State<LoginTextField> {
  final code = CountryCodes.detailsForLocale().dialCode;
  bool focused = false;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Positioned(
      left: width * 0.1,
      right: width * 0.1,
      bottom: height * 0.25,
      child: TextFormField(
        cursorColor: Colors.green,
        keyboardType: TextInputType.number,
        onTap: () {
          setState(() {
            focused = true;
          });
        },
        onEditingComplete: () {
          setState(() {
            focused = false;
          });
          FocusScope.of(context).unfocus();
        },
        controller: widget.controller,
        decoration: InputDecoration(
          prefixIcon: Container(
            padding: const EdgeInsets.all(20),
            width: width * 0.2,
            child: Row(
              children: [
                Text(
                  code.toString(),
                  style: TextStyle(
                      fontSize: 20,
                      color: focused ? Colors.green : Colors.black),
                ),
              ],
            ),
          ),
          hintText: 'phone number',
          hintStyle:
              GoogleFonts.merriweather(fontSize: 15, color: Colors.green),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              color: Colors.black,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(
              color: Colors.green,
            ),
          ),
        ),
      ),
    );
  }
}
