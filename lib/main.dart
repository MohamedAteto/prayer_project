import 'package:flutter/material.dart';
import 'package:prayer_project/provider/prayer_provider.dart';
import 'package:prayer_project/screens/prayer_homepage_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        prayer_provder();
      },
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: PrayerHomepageScreen(),
      ),
    );
  }
}
