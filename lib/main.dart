import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'firebase_options.dart'; 
import 'pages/splash_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/login_page.dart.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apotek Kasir',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
        primarySwatch: Colors.teal
      ),
      home: HomePage(),
      routes: {
        '/splash': (context) => SplashScreen(),
        'login': (context) => const LoginPage(),
        'register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}