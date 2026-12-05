import 'package:material_ui/material_ui.dart';

class Customtextformfield extends StatelessWidget {
  final String Label;
  final String Hint;
  final Icon prefixIcon;
  final IconButton? suffixIcon;
  final TextEditingController controller;
  final String? Function(String? value)? validator;
  final bool? obscureText;
  Customtextformfield({
    super.key,
    required this.Label,
    required this.Hint,
    required this.controller,
    required this.prefixIcon,
    this.suffixIcon,
    required this.validator,
    this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15, left: 40, right: 40),
      child: TextFormField(
        obscureText: obscureText ?? false,
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          fillColor: const Color.fromARGB(23, 155, 39, 176),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          labelText: Label,
          hintText: Hint,
          suffixIcon: suffixIcon,
          suffixIconColor: const Color.fromARGB(255, 3, 88, 79),
          prefixIcon: prefixIcon,
          prefixIconColor: Colors.teal,
        ),
      ),
    );
  }
}
