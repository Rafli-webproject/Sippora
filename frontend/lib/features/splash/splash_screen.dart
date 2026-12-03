import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart'; // Tambahkan ini untuk navigasi nanti
import '../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer untuk pindah ke halaman Login setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/login'); // Pindah ke Login (GoRouter)
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Menghitung tinggi layar untuk responsivitas posisi teks
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_screen.png',
              fit: BoxFit.cover,
            ),
          ),
          
          // 2. Logo & Judul di Bagian Atas
          Positioned(
            top: screenHeight * 0.12, // Posisi 12% dari atas layar (lebih tinggi)
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_cafe, color: AppColors.primary, size: 45),
                const SizedBox(height: 8),
                
                // Teks Sippora dengan Font Baru yang Lebih Keren
                Text(
                  'Sippora',
                  style: GoogleFonts.outfit( // Menggunakan font Outfit
                    fontSize: 54,
                    fontWeight: FontWeight.w900, // Sangat tebal (ExtraBold/Black)
                    color: AppColors.primary,
                    letterSpacing: 1.5,
                  ),
                ),
                
                Text(
                  'Good Drink, Good Mood',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: AppColors.textMain,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // 3. Teks "Powered by" di Bagian Bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Text(
                'Powered by UMKM Lokal',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}