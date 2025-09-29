import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groomglam/confiq/app_colors.dart';

class AppStyle {
  static TextStyle splashStyle = GoogleFonts.ubuntu(
    fontSize: 33,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static ButtonStyle primaryButton = ElevatedButton.styleFrom(
    minimumSize: const Size(200, 48),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
    backgroundColor: AppColors.primaryColor,
  );
}
// class AppButton {

// }
