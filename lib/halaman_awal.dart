import 'package:flutter/material.dart';

// 'show' dipakai supaya kelas lain di file-file itu tidak bentrok
import 'main.dart' show LoginPage;
import 'register.dart' show RegisterPage;

// ---------- Warna ----------
const _navy = Color(0xFF1F2A52);
const _label = Color(0xFF4A5578);
const _gradStart = Color(0xFF202F55);
const _gradEnd = Color(0xFF4565B8);

class HalamanAwalPage extends StatelessWidget {
  const HalamanAwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Latar gradasi: biru tua (atas) -> periwinkle -> putih (bawah)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3B4488),
              Color(0xFF6C78B8),
              Color(0xFFB4C0EE),
              Color(0xFFF7F8FD),
              Colors.white,
            ],
            stops: [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---------- Logo ----------
                    Center(
                      child: Image.asset(
                        'assets/images/logo_brudy.png',
                        width: 270,
                        height: 270,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.school,
                          size: 160,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ---------- Judul ----------
                    const Text(
                      'Belajar Bareng,\nBersama BRUDY.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: _navy,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ---------- Deskripsi ----------
                    const Text(
                      'BRUDY mencocokkan kamu dengan mahasiswa lain yang '
                      'satu mata kuliah, satu level dan jadwalnya klop — '
                      'buat ketemu langsung, bukan cuma chat.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: _label,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // ---------- Tombol Buat Akun ----------
                    _GradientButton(
                      text: 'Buat Akun',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RegisterPage()),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // ---------- Tombol Masuk ----------
                    _OutlineButton(
                      text: 'Sudah Punya Akun? Masuk',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- Tombol gradasi ----------
class _GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _GradientButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(28));
    return Container(
      height: 68,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(colors: [_gradStart, _gradEnd]),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- Tombol outline putih ----------
class _OutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _OutlineButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(28));
    return Container(
      height: 68,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radius,
        border: Border.all(color: _navy, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: _navy,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
