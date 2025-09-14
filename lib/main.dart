import 'package:flutter/material.dart';
import 'package:streams/routes.dart';
import 'package:streams/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      
      onGenerateRoute: Routes.onGenrateRoute,
      initialRoute: HomeScreen.routeName,
    );
  }
}