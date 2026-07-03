import 'package:flutter/material.dart';
import 'package:sewa_mobil/pages/welcome/welcome_page.dart';
import '../../api/api_service.dart';
import 'hubungi_kami.dart';
import 'package:sewa_mobil/pages/main_page.dart';
import 'form_pendaftaran.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final ApiService _apiService = ApiService();
  
  bool _isLoading = true;
  String _name = '';
  String _email = '';

  // Data berita statis (bisa diganti dengan data dari API)
  final List<Map<String, dynamic>> newsList = [
    {
      'id': 1,
      'title': 'Penerimaan Siswa Baru Tahun Ajaran 2025/2026',
      'date': '1 November 2025',
      'category': 'Pengumuman',
      'image': 'assets/img/pendaftaran.jpg',
      'description': 'PAUD Harum membuka pendaftaran siswa baru untuk tahun ajaran 2025/2026. Pendaftaran dibuka mulai 1 November hingga 31 Desember 2025. Segera daftarkan putra-putri Anda!',
      'icon': Icons.school,
      'color': Color(0xFF0D47A1),
    },
    {
      'id': 2,
      'title': 'PAUD Harum Juara 1 Lomba Menari Tingkat Provinsi',
      'date': '15 Oktober 2025',
      'category': 'Prestasi',
      'image': 'assets/img/paud.jpg',
      'description': 'Tim tari PAUD Harum berhasil meraih juara 1 dalam lomba tari tradisional tingkat provinsi Jawa Barat. Prestasi membanggakan ini diraih setelah berlatih keras selama 3 bulan.',
      'icon': Icons.emoji_events,
      'color': Color(0xFFFFB300),
    },
    {
      'id': 3,
      'title': 'Kegiatan Field Trip ke Kebun Binatang',
      'date': '20 Oktober 2025',
      'category': 'Kegiatan',
      'image': 'assets/img/paud.jpg',
      'description': 'Siswa-siswi PAUD Harum mengikuti kegiatan field trip ke Kebun Binatang Bandung. Kegiatan ini bertujuan untuk mengenalkan berbagai jenis hewan kepada anak-anak.',
      'icon': Icons.explore,
      'color': Color(0xFF43A047),
    },
    {
      'id': 4,
      'title': 'Lomba Mewarnai Tingkat Kecamatan',
      'date': '5 November 2025',
      'category': 'Lomba',
      'image': 'assets/img/paud.jpg',
      'description': 'PAUD Harum akan mengadakan lomba mewarnai tingkat kecamatan pada tanggal 15 November 2025. Peserta terbuka untuk semua siswa PAUD se-kecamatan.',
      'icon': Icons.palette,
      'color': Color(0xFFE53935),
    },
    {
      'id': 5,
      'title': 'Pelatihan Guru PAUD: Metode Pembelajaran Kreatif',
      'date': '25 Oktober 2025',
      'category': 'Pelatihan',
      'image': 'assets/img/paud.jpg',
      'description': 'Para guru PAUD Harum mengikuti pelatihan metode pembelajaran kreatif untuk meningkatkan kualitas pengajaran dan mengembangkan kreativitas anak didik.',
      'icon': Icons.psychology,
      'color': Color(0xFF8E24AA),
    },
    {
      'id': 6,
      'title': 'Peringatan Hari Anak Nasional',
      'date': '23 Juli 2025',
      'category': 'Perayaan',
      'image': 'assets/img/paud.jpg',
      'description': 'PAUD Harum merayakan Hari Anak Nasional dengan berbagai kegiatan menarik seperti pentas seni, games, dan pembagian hadiah untuk semua siswa.',
      'icon': Icons.celebration,
      'color': Color(0xFFFF6F00),
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      var result = await _apiService.getUser();
      
      if (result['success'] == true) {
        var userData = result['data'];
        
        if (userData != null && mounted) {
          setState(() {
            _name = userData['name']?.toString() ?? '';
            _email = userData['email']?.toString() ?? '';
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text(
          'BERITA & KEGIATAN PAUD',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: _isLoading
                        ? CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D47A1)),
                          )
                        : Text(
                            _name.isNotEmpty ? _name[0].toUpperCase() : 'U',
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D47A1),
                            ),
                          ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _isLoading ? 'Loading...' : (_name.isEmpty ? 'User' : _name),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _isLoading ? '' : (_email.isEmpty ? '' : _email),
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Color(0xFF0D47A1)),
              title: Text('Beranda', style: TextStyle(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => MainPage()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_page, color: Color(0xFF0D47A1)),
              title: Text('Hubungi Kami', style: TextStyle(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => HubungiKami()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.app_registration, color: Color(0xFF0D47A1)),
              title: Text('Pendaftaran Siswa', style: TextStyle(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => FormPendaftaran()),
                );
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Keluar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500)),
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Hero Section
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 30, horizontal: 24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.newspaper,
                        size: 60,
                        color: Colors.white,
                      ),
                      SizedBox(height: 15),
                      Text(
                        'Berita & Kegiatan Terkini',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Update informasi dan aktivitas PAUD Harum',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // News List
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: newsList.map((news) {
                    return _buildNewsCard(
                      title: news['title'],
                      date: news['date'],
                      category: news['category'],
                      description: news['description'],
                      icon: news['icon'],
                      color: news['color'],
                      onTap: () {
                        _showNewsDetail(context, news);
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard({
    required String title,
    required String date,
    required String category,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header dengan gradient
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              category,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Content
              Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: 6),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Spacer(),
                        Text(
                          'Baca Selengkapnya',
                          style: TextStyle(
                            fontSize: 13,
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: color,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNewsDetail(BuildContext context, Map<String, dynamic> news) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category badge
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [news['color'], news['color'].withOpacity(0.7)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        news['category'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    // Title
                    Text(
                      news['title'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 12),
                    // Date
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: 8),
                        Text(
                          news['date'],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Divider(),
                    SizedBox(height: 20),
                    // Description
                    Text(
                      news['description'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.8,
                        letterSpacing: 0.3,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 30),
                    // Close button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: news['color'],
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Tutup',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}