import 'package:flutter/material.dart';
import 'package:in_proportion/in_proportion.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SfsInitBuilder(
      // The screen you designed for, here a Google Pixel 10 Pro. Replace it with
      // the size of your own device: MediaQuery.sizeOf(context) tells you.
      mobileSize: const Size(411.4, 918.1),
      orientationAware: true,
      builder: (context, child) => const MaterialApp(home: HomeScreen()),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 160.w,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.indigo,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            'Hello',
            style: TextStyle(fontSize: 16.s, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
