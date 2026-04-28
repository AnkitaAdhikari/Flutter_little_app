import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.isPassword=false,
  });

  @override
  State<CustomTextField> createState() =>
      _CustomTextFieldState();
}

class _CustomTextFieldState
    extends State<CustomTextField> {

  bool obscure=false;

  @override
  void initState() {
    super.initState();
    obscure=widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {

    return TextField(
      controller: widget.controller,
      obscureText: obscure,

      decoration: InputDecoration(
        hintText: widget.hint,

        prefixIcon:
        Icon(widget.icon),

        filled:true,
        fillColor:
        Colors.grey.shade100,

        contentPadding:
        const EdgeInsets.symmetric(
            vertical:18),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide:
          BorderSide.none,
        ),

        suffixIcon:
        widget.isPassword
            ? IconButton(
          icon: Icon(
            obscure
                ? Icons.visibility_off
                : Icons.visibility,
          ),
          onPressed: (){
            setState(() {
              obscure=!obscure;
            });
          },
        )
            : null,
      ),
    );
  }
}