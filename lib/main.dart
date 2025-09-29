import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groomglam/confiq/app_routes.dart';
import 'package:groomglam/core/login_interceptor.dart';
import 'package:groomglam/feautures/screens/splash_screen.dart';
import 'package:groomglam/utils/sharedpref_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSharedPrefs.initialize();

  runApp(const ProviderScope(child: MyWidget()));
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'GROOM & GLAM',              
      onGenerateRoute: generateRoute,
      theme: ThemeData(textTheme: GoogleFonts.ubuntuTextTheme()),
      initialRoute: AppRoutes.splash,
      home: const SplashScreen(),
    );
  }
}
