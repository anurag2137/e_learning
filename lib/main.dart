import 'package:eplatform/screen%20/game_screen.dart';
import 'package:eplatform/screen%20/loginscreen.dart';
import 'package:eplatform/screen%20/online_class_screen.dart';
 // Import your new screen for image-to-text functionality
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Online Class App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login', // Set the initial route
      routes: {
        '/login': (context) => LoginScreen(),
        '/online-class': (context) => DyslexiaLearningPlatform(),
        '/game': (context) => QuizGame(),

      },
    );
  }
}
