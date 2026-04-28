import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final bool loading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: 56,

      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xff4F6CFF),
              Color(0xff6B5BFF),
            ],
          ),
          borderRadius:
          BorderRadius.circular(18),
        ),

        child: ElevatedButton(
          onPressed: loading
              ? null
              : onPressed,

          style: ElevatedButton.styleFrom(
            backgroundColor:
            Colors.transparent,
            shadowColor:
            Colors.transparent,
          ),

          child: loading
              ? const CircularProgressIndicator(
            color: Colors.white,
          )
              : Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}