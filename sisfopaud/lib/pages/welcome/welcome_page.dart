import 'package:flutter/material.dart';
import './tombol_registrasi.dart';
import './tombol_login.dart';
import './tombol_guest.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 12),
          children: [
            Image.asset(
              'assets/img/paud.jpg',
              height: 200,
              fit: BoxFit.fitHeight,
            ),
            SizedBox(height: 20),
            Text(
              "selamat datang di PAUD Harum",
              style: TextStyle(
                fontSize: 36,
                color: Color.fromARGB(255, 0, 0, 0),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Text(
              "ini adalah aplikasi sistem informasi akademik PAUD Harum, silahkan daftar jika belum memiliki akun, atau guest untuk sekedar melihat-lihat",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 51),
            TombolRegistrasi(),
            SizedBox(height: 15),
            TombolLogin(),
            SizedBox(height: 15),
            TombolGuest(),
          ],
        ),
      ),
    );
  }
}
