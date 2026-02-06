import 'package:flutter/material.dart';
import 'package:tontine_app/core/constants/constants.dart';

class DropdownInputTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData icon;
  // final TextInputType? textInputType;
  const DropdownInputTextField({
    Key? key,
    required this.controller,
    required this.labelText,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        labelStyle: const TextStyle(
          fontSize: 15,
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(
              color: borderColor,
            )),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(
              color: borderColor,
            )),
      ),

    );
  }
}
