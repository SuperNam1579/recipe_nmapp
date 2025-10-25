import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/recipe_provider.dart';
import 'screens/recipe_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RecipeProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'สูตรอาหาร NM',
        theme: ThemeData(
          primaryColor: const Color(0xFFB1E1FA),
          scaffoldBackgroundColor: const Color(0xFFEAF8FF),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFB1E1FA),
            foregroundColor: Colors.black87,
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: Color(0xFFB1E1FA),
            foregroundColor: Colors.white,
          ),
        ),
        home: const RecipeListScreen(),
      ),
    );
  }
}
