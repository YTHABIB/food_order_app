import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // ৩ সেকেন্ড পর স্বয়ংক্রিয়ভাবে Home Screen-এ চলে যাওয়ার জন্য
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Center(
            child: Text(
              'Foodoo',
              style: GoogleFonts.lobster(
                fontSize: 60,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),

          Positioned(
            bottom: 0, // ছবিটা একটু নিচে নামিয়ে দেওয়ার জন্য
            left: 0,
            right: 0,
            child: Image.network(
              'https://image2url.com/r2/default/images/1773072075749-cf02e301-33f9-4eb4-b791-07144df49c39.png', // আপনার আসল বার্গারের ছবি (asset) থাকলে এখানে ব্যবহার করবেন
              height: 300,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}