import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groomglam/confiq/app_assets.dart';
import 'package:groomglam/confiq/app_colors.dart' as app_colors;
import 'package:groomglam/confiq/app_routes.dart';
import 'package:groomglam/confiq/app_style.dart';
import 'package:groomglam/repo/auth_provider.dart';
import 'package:groomglam/utils/sharedpref_local.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String mobileNumber;
  final int otp;

  const OtpVerificationScreen({
    super.key,
    required this.mobileNumber,
    required this.otp, // store otp if needed
  });

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  int _secondsRemaining = 120;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    for (var c in otpControllers) {
      c.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  String getOtp() => otpControllers.map((c) => c.text).join();

  Future<void> verifyOtp() async {
    if (!_formKey.currentState!.validate()) return;
    String otp = getOtp();
    if (otp.length != 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Enter complete OTP")));
      return;
    }

    try {
      final verifyOtpResponse = await ref.read(
        verifyOtpprovider((widget.mobileNumber, otp)).future,
      );

      if (verifyOtpResponse.status == "success") {
        await AppSharedPrefs.setInt(
          AppSharedKeys.userId,
          verifyOtpResponse.data.userId,
        );

        final userId = AppSharedPrefs.getInt(AppSharedKeys.userId);

        if (userId != 0) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("OTP Verified!"),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.setup);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("User Id is empty"),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(verifyOtpResponse.message),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  void resendOtp() {
    setState(() => _secondsRemaining = 120);
    startTimer();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("OTP has been resent")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.35,
                  child: SvgPicture.asset(AppAssets.reset, fit: BoxFit.contain),
                ),
                const SizedBox(height: 10),
                Text(
                  "Reset your password",
                  style: GoogleFonts.ubuntu(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "OTP is sent to your Mobile number",
                  style: GoogleFonts.ubuntu(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),

                // 👇 Added "Edit mobile number?" button
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // go back to ResetPasswordScreen
                  },
                  child: Text(
                    "Edit mobile number?",
                    style: GoogleFonts.ubuntu(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: app_colors.AppColors.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  widget.mobileNumber,
                  style: GoogleFonts.ubuntu(
                    fontSize: 16,
                    color: app_colors.AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),

                // OTP Fields
                Form(
                  key: _formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: 50,
                        child: TextFormField(
                          controller: otpControllers[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: InputDecoration(
                            counterText: "",
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey.shade400,
                                width: 2,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: app_colors.AppColors.primaryColor,
                                width: 2,
                              ),
                            ),
                          ),
                          validator:
                              (value) =>
                                  (value == null || value.isEmpty) ? "" : null,
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 5) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 20),

                GestureDetector(
                  onTap: _secondsRemaining == 0 ? resendOtp : null,
                  child: Text(
                    _secondsRemaining > 0
                        ? "Didn't receive the OTP? Retry in $_secondsRemaining s"
                        : "Resend OTP",
                    style: GoogleFonts.ubuntu(
                      fontSize: 14,
                      color:
                          _secondsRemaining == 0
                              ? app_colors.AppColors.primaryColor
                              : Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Verify Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: AppStyle.primaryButton,
                    onPressed: verifyOtp,
                    child: Text(
                      "Verify",
                      style: GoogleFonts.ubuntu(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
