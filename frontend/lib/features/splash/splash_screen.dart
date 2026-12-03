import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
      // Nanti kita arahkan ke '/login' menggunakan GoRouter
      print("Waktu habis, harusnya pindah ke Login");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Background Image (Memenuhi Layar)
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_screen.png',
              fit: BoxFit.cover,
            ),
          ),
          
          // 2. Logo & Judul di Bagian Atas (Sesuai Referensi)
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 120.0), // Jarak dari atas layar
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon Gelas Warna Hijau
                  const Icon(Icons.local_cafe, color: AppColors.primary, size: 50),
                  const SizedBox(height: 8),
                  
                  // Nama Aplikasi Warna Hijau Gelap
                  Text(
                    'Sippora',
                    style: GoogleFonts.poppins(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      letterSpacing: 1.2,
                    ),
                  ),
                  
                  // Tagline
                  Text(
                    'Good Drink, Good Mood',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: AppColors.textMain, // Warna teks utama (gelap)
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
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
                  color: AppColors.primary, // Warna hijau agar menyatu
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}