import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groomglam/confiq/app_assets.dart';
import 'package:groomglam/confiq/app_colors.dart' as app_colors;
import 'package:groomglam/confiq/app_routes.dart';
import 'package:groomglam/confiq/app_style.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Top Illustration
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.35,
                child: SvgPicture.asset(AppAssets.welcome, fit: BoxFit.contain),
              ),

              const SizedBox(height: 30),

              /// Title
              Text(
                "Welcome!",
                style: GoogleFonts.ubuntu(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              /// Description
              Text(
                "Groom & Glam connects clients with salon and spa experts for beauty and wellness services.",
                style: GoogleFonts.ubuntu(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              /// Login Button
              SizedBox(
                width: 200,
                height: 48,
                child: ElevatedButton(
                  style: AppStyle.primaryButton,
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.login);
                  },
                  child: Text(
                    "Login",
                    style: GoogleFonts.ubuntu(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// Sign Up Button (Outlined)
              SizedBox(
                width: 200,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: app_colors.AppColors.primaryColor,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signup);
                  },
                  child: Text(
                    "Sign Up",
                    style: GoogleFonts.ubuntu(
                      color: app_colors.AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Text.rich(
                textAlign: TextAlign.center,
                style: GoogleFonts.ubuntu(fontSize: 13, color: Colors.black87),
                TextSpan(
                  text: "By continuing, you agree to our ",
                  style: GoogleFonts.ubuntu(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                  children: [
                    TextSpan(
                      text: "Terms & Conditions ",
                      style: GoogleFonts.ubuntu(
                        fontSize: 13,
                        color: app_colors.AppColors.secondryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: "and ",
                      style: GoogleFonts.ubuntu(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                    TextSpan(
                      text: "Privacy Policy",
                      style: GoogleFonts.ubuntu(
                        fontSize: 13,
                        color: app_colors.AppColors.secondryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
