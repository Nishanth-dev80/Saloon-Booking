import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groomglam/feautures/screens/home_screen.dart';
import 'package:groomglam/feautures/screens/login_screen.dart';
import 'package:groomglam/feautures/screens/onboarding_screen.dart';
import 'package:groomglam/feautures/screens/otp_screen.dart';
import 'package:groomglam/feautures/screens/password_setup_screen.dart';
import 'package:groomglam/feautures/screens/reset_password_screen.dart';
import 'package:groomglam/feautures/screens/signup_screen.dart';
import 'package:groomglam/feautures/screens/splash_screen.dart';
import 'package:groomglam/feautures/screens/welcome_screen.dart';

class AppRoutes {
  static const String splash = "/splash";
  static const String onboard = "/onboard";
  static const String welcome = "/welcome";
  static const String login = "/login";
  static const String reset = "/reset";
  static const String otp = "/otp";
  static const String setup = "/setup";
  static const String signup = "/signup";
  static const String home = "/home";

  // static var splashScreen;
}

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.splash:
      return MaterialPageRoute(builder: (_) => const SplashScreen());
    case AppRoutes.onboard:
      return MaterialPageRoute(builder: (_) => const OnboardingPage());
    case AppRoutes.welcome:
      return MaterialPageRoute(builder: (_) => const WelcomePage());
    case AppRoutes.login:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    case AppRoutes.reset:
      return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
    case AppRoutes.otp:
      return MaterialPageRoute(
        builder: (_) => const OtpVerificationScreen(mobileNumber: '', otp: 0),
      );
    case AppRoutes.setup:
      return MaterialPageRoute(builder: (_) => const PasswordSetupScreen());
    case AppRoutes.signup:
      return MaterialPageRoute(builder: (_) => SignupScreen());
    case AppRoutes.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());

    default:
      return MaterialPageRoute(
        builder:
            (_) => Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: Text(
                  "Route not found",
                  style: GoogleFonts.ubuntu(color: Colors.black, fontSize: 20),
                ),
              ),
            ),
      );
  }
}
