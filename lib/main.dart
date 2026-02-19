import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tal3/User/report_reason_page.dart';
import './services/firebase_options.dart';
import 'app_theme.dart';

import 'User/home_page.dart';
import 'User/search_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TaSApp());
}

class TaSApp extends StatelessWidget {
  const TaSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
        ),
      ),
home: const HomePage(),
      
    );
  }
}
