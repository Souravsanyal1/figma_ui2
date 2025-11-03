import 'package:figma_ui2/Screens/Splash%20screen.dart' hide MyHomeScreen;
import 'package:flutter/material.dart';

import 'Screens/home.dart';
import 'Screens/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => MyHomeScreen(),
        '/profile': (context) => ProfilePage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
        // '/home' : (context) => Myhomepage(),
      },
    );
  }
}



