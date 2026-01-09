import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF205C2E),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Logo Polinema di tengah
            const Spacer(flex: 2),
            Center(
              child: Image.asset(
                'assets/images/logo_polinema.png',
                width: 160,
                height: 160,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'TOBACCO DRY TECH',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
            // const SizedBox(height: 8),
            // Text(
            //   'Inovasi Teknologi Pengering Tembakau Berbasis Forced Heat Flow Terintegrasi IoT Guna Mendukung Produktivitas Pertanian Tembakau Berkelanjutan.',
            //   style: GoogleFonts.poppins(
            //     fontSize: 13,
            //     color: Colors.white.withOpacity(0.9),
            //   ),
            //   textAlign: TextAlign.center,
            // ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF205C2E),
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
              ),
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/dashboard');
              },
              child: Text('MULAI', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
