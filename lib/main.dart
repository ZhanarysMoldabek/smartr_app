import 'package:flutter/material.dart';
import 'splash_login_page.dart';
import 'job_listings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smartr App',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Start with login page - after login you can navigate to job listings
      home: const SplashLoginPage(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/login': (context) => const SplashLoginPage(),
        '/jobs': (context) => const JobListingsPage(),
      },
    );
  }
}
