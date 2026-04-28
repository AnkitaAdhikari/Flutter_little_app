// import 'package:flutter/material.dart';
// import 'app_colors.dart';
//
// class AppStyles {
//   AppStyles._();
//
//   // =========================
//   // BACKGROUNDS
//   // =========================
//
//   static const LinearGradient pageGradient = LinearGradient(
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//     colors: [
//       AppColors.bgTop,
//       Colors.white,
//     ],
//   );
//
//   static const BoxDecoration backgroundDecoration = BoxDecoration(
//     gradient: pageGradient,
//   );
//
//   // =========================
//   // CARDS / CONTAINERS
//   // =========================
//
//   static BoxDecoration cardDecoration = BoxDecoration(
//     color: Colors.white,
//     borderRadius: BorderRadius.circular(30),
//     boxShadow: const [
//       BoxShadow(
//         blurRadius: 20,
//         color: Colors.black12,
//         offset: Offset(0, 8),
//       ),
//     ],
//   );
//
//   static BoxDecoration primaryButtonGradient = BoxDecoration(
//     gradient: const LinearGradient(
//       colors: [
//         AppColors.primary,
//         AppColors.secondary,
//       ],
//     ),
//     borderRadius: BorderRadius.circular(18),
//   );
//
//   static BoxDecoration socialButtonDecoration = BoxDecoration(
//     borderRadius: BorderRadius.circular(16),
//     border: Border.all(
//       color: Colors.grey.shade300,
//     ),
//   );
//
//   static BoxDecoration verificationIconDecoration = BoxDecoration(
//     shape: BoxShape.circle,
//     gradient: const LinearGradient(
//       colors: [
//         Colors.indigo,
//         Colors.blueAccent,
//       ],
//     ),
//     boxShadow: [
//       BoxShadow(
//         blurRadius: 20,
//         color: Colors.indigo.withOpacity(.25),
//         offset: const Offset(0, 8),
//       )
//     ],
//   );
//
//   static BoxDecoration authCircleDecoration = BoxDecoration(
//     color: Colors.indigo.shade100,
//     shape: BoxShape.circle,
//   );
//
//   // =========================
//   // BUTTONS
//   // =========================
//
//   static ButtonStyle transparentButton =
//   ElevatedButton.styleFrom(
//     backgroundColor: Colors.transparent,
//     shadowColor: Colors.transparent,
//   );
//
//   // =========================
//   // INPUTS
//   // =========================
//
//   static InputDecoration inputField(
//       String hint,
//       IconData icon, {
//         Widget? suffix,
//       }) {
//     return InputDecoration(
//       hintText: hint,
//       prefixIcon: Icon(icon),
//       suffixIcon: suffix,
//
//       filled: true,
//       fillColor: Colors.grey.shade100,
//
//       contentPadding: const EdgeInsets.symmetric(
//         vertical: 18,
//         horizontal: 16,
//       ),
//
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(18),
//         borderSide: BorderSide.none,
//       ),
//
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(18),
//         borderSide: BorderSide.none,
//       ),
//
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(18),
//         borderSide: const BorderSide(
//           color: AppColors.primary,
//         ),
//       ),
//     );
//   }
//
//   static InputDecoration otpField() {
//     return inputField(
//       "Enter OTP",
//       Icons.lock_clock,
//     );
//   }
//
//   // =========================
//   // TEXT STYLES
//   // =========================
//
//   static const heading = TextStyle(
//     fontSize: 34,
//     fontWeight: FontWeight.bold,
//   );
//
//   static const subHeading = TextStyle(
//     fontSize: 16,
//     color: Colors.grey,
//   );
//
//   static const sectionTitle = TextStyle(
//     fontSize: 18,
//     fontWeight: FontWeight.w600,
//   );
//
//   static const whiteButtonText = TextStyle(
//     color: Colors.white,
//     fontSize: 17,
//     fontWeight: FontWeight.w600,
//   );
//
//   static const linkText = TextStyle(
//     color: Colors.indigo,
//     fontWeight: FontWeight.bold,
//   );
//
//   static const otpTextStyle = TextStyle(
//     fontSize: 24,
//     fontWeight: FontWeight.bold,
//     letterSpacing: 8,
//   );
//
//   // =========================
//   // COMMON SPACING
//   // =========================
//
//   static const gap8 = SizedBox(height: 8);
//   static const gap14 = SizedBox(height: 14);
//   static const gap18 = SizedBox(height: 18);
//   static const gap24 = SizedBox(height: 24);
//   static const gap30 = SizedBox(height: 30);
//
//   // =========================
//   // DIVIDER OR
//   // =========================
//
//   static const authDivider = Row(
//     children: [
//       Expanded(child: Divider()),
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 12),
//         child: Text("OR"),
//       ),
//       Expanded(child: Divider()),
//     ],
//   );
// }