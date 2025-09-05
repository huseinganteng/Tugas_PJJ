//---IMPORT PACKAGES YANG DIBUTUHKAN---\\
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/todo_provider.dart';
import 'screens/home_screen.dart';

//---FUNGSI MAIN - ENTRY POINT APLIKASI---\\
void main() {
  runApp(
    //---BUNGKUS SELURUH APP DENGAN PROVIDER---\\
    ChangeNotifierProvider(
      create: (_) => TodoProvider(),
      child: const MyApp(),
    ),
  );
}

//---WIDGET UTAMA APLIKASI---\\
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App - State Management Demo',
      
      //---PENGATURAN TEMA APLIKASI---\\
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          elevation: 4,
        ),
      ),
      
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
