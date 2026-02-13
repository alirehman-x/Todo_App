import 'package:flutter/material.dart';
import 'constants.dart';
import 'homepage.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async{

  //init hive
  await Hive.initFlutter();
  // open box
  var mybox = await Hive.openBox('mybox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        fontFamily: AppFonts.primaryFont,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          foregroundColor: AppColors.textLight,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primary,
        ),
      ),
      home: const Homepage(),
    );
  }
}
