import 'package:flutter/material.dart';
import 'package:sewa_mobil/pages/welcome/welcome_page.dart';
import 'hubungi_kami.dart';
import 'package:sewa_mobil/pages/main_page.dart';
import 'form_pendaftaran.dart';

class Pendaftaran extends StatelessWidget {
  const Pendaftaran({super.key});

  @override
/// ***********  ✨ Windsurf Command ⭐  ************
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text(
          'SISTEM INFORMASI PAUD HARUM',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 17,
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header Sidebar
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Sidebar',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            // Menu Items
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Tentang Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => MainPage()),
                  (route) => false,
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.contact_page),
              title: Text('Hubungi Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => HubungiKami()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Pendaftaran siswa'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => FormPendaftaran()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Keluar'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => WelcomePage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          children: [
            Image.asset(
              'assets/img/paud.jpg',
              height: 300,
              fit: BoxFit.fitHeight,
            ),
            SizedBox(height: 15),
            Text(
              'Sejarah PAUD Harum Berdiri pd tgl 18-12-2006, Sampai dgn sekarang, PAUD Harum adalah PAUD non formal SPS (Sekolah PAUD Sejenis) Di bwh yayasan Citra Sejahtra yg ketua yayasannya pak Slamet Laimu dan kepseknya bu Ermawati.',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 15),
            Text(
              'VISI PAUD Harum',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Bermain sambil belajar untuk merangsang pertumbuhan intelegensi, '
              'Sikap dan Kepribadian Anak yang BAIK dan OPTIMIS dalam menyongsong masa depan.',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 15),
            Text(
              'MISI PAUD Harum',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '1. Membantu memberikan dasar kepada anak tentang perkembangan sikap, pengetahuan, '
              'ketrampilan dan daya cipta yang diperlukan anak dalam menyesuaikan diri dengan lingkungannya '
              'dan pertumbuhan serta perkembangan selanjutnya.\n\n'
              '2. Memberikan pelayanan pendidikan pada anak usia dini untuk keperluan tumbuh kembang anak secara wajar.\n\n'
              '3. Membantu orang tua dari anak usia dini yang ada di sekitar tempat belajar, untuk memahami potensi-potensi '
              'yang dimiliki anak dan responnya sehingga potensi itu dapat berfungsi secara baik sejak dini.',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
