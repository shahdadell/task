import 'package:flutter/material.dart';
import 'package:task/HomeScreen.dart';
import 'package:task/home.dart';
import 'package:task/plans.dart';
import 'package:task/Register.dart';
import 'package:task/SignIn.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        Register.routeName: (context) => Register(),
        Plans.routeName: (context) => Plans(),
        SignIn.routeName: (context) => SignIn(),
        Home.routeName: (context) => Home(),
      },
      initialRoute: HomeScreen.routeName,
    );
  }
}