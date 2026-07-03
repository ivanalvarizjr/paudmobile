import 'package:flutter/material.dart';
import '../../api/api_service.dart'; // ✅ DIPERBAIKI: Hapus .bak
import 'logout.dart';
import 'hubungi_kami.dart';
import 'form_pendaftaran.dart';
import '../main_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ApiService _apiService = ApiService();
  
  bool _isLoading = true;
  String _name = '';
  String _email = '';
  String _phone = '';
  String _role = '';
  String _errorMessage = '';
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      var result = await _apiService.getUser();
      
      print('=== DEBUG START ===');
      print('Full Result: $result');
      print('Success: ${result['success']}');
      
      if (result['success'] == true) {
        // ✅ DIPERBAIKI: Backend mengembalikan data di 'user' bukan 'data'
        var userData = result['user'];
        
        print('User Data: $userData');
        print('Name from API: ${userData['name']}');
        print('Email from API: ${userData['email']}');
        print('Phone from API: ${userData['phone']}');
        print('Role from API: ${userData['role']}');

        if (userData != null) {
          setState(() {
            _name = userData['name']?.toString() ?? '';
            _email = userData['email']?.toString() ?? '';
            _phone = userData['phone']?.toString() ?? '';
            _role = userData['role']?.toString() ?? 'user';
            _isLoading = false;
          });
          
          print('Name after setState: $_name');
          print('Email after setState: $_email');
          print('Phone after setState: $_phone');
          print('Role after setState: $_role');
          print('=== DEBUG END ===');
        } else {
          setState(() {
            _errorMessage = 'Data user tidak ditemukan di response';
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = result['message']?.toString() ?? 'Gagal memuat data';
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        _errorMessage = 'Terjadi kesalahan: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text(
          'HALAMAN PROFILE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 17,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadUserData,
            tooltip: 'Refresh',
          ),
        ],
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
                    child: Text(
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
              leading: Icon(Icons.home),
              title: Text('Beranda'),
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
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => HubungiKami()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.app_registration),
              title: Text('Pendaftaran Siswa'),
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
              title: Text('Keluar', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                // Trigger logout via Logout widget or navigate to it
              },
            ),
          ],
        ),
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: Color(0xFF0D47A1),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Memuat data profile...',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 80,
                          color: Colors.red,
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Gagal Memuat Data',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          _errorMessage,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 30),
                        ElevatedButton.icon(
                          onPressed: _loadUserData,
                          icon: Icon(Icons.refresh),
                          label: Text('Coba Lagi'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF0D47A1),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadUserData,
                  color: Color(0xFF0D47A1),
                  child: ListView(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    children: [
                      // Profile Picture
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)],
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 60,
                                backgroundColor: Colors.white,
                                child: Text(
                                  _name.isNotEmpty ? _name[0].toUpperCase() : 'U',
                                  style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0D47A1),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 5,
                              right: 5,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Color(0xFF0D47A1),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      
                      // Nama User (Center)
                      Center(
                        child: Text(
                          _name.isNotEmpty ? _name : 'Nama belum diisi',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _name.isNotEmpty ? Colors.black87 : Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Center(
                        child: Text(
                          _email.isNotEmpty ? _email : 'Email belum diisi',
                          style: TextStyle(
                            fontSize: 14,
                            color: _email.isNotEmpty ? Colors.grey[600] : Colors.grey[400],
                          ),
                        ),
                      ),
                      
                      // Role Badge
                      if (_role.isNotEmpty)
                        Center(
                          child: Container(
                            margin: EdgeInsets.only(top: 10),
                            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                            decoration: BoxDecoration(
                              color: _role == 'admin' ? Colors.orange : Color(0xFF0D47A1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _role.toUpperCase(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      
                      SizedBox(height: 30),

                      // Card Info Profile
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Color(0xFF0D47A1),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Informasi Profile',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0D47A1),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(height: 30, thickness: 1),
                              
                              // Nama
                              _buildProfileItem(
                                icon: Icons.account_circle_outlined,
                                label: 'Nama Lengkap',
                                value: _name,
                              ),
                              SizedBox(height: 20),
                              
                              // Email
                              _buildProfileItem(
                                icon: Icons.email_outlined,
                                label: 'Email',
                                value: _email,
                              ),
                              SizedBox(height: 20),
                              
                              // Phone
                              _buildProfileItem(
                                icon: Icons.phone,
                                label: 'No. Handphone',
                                value: _phone,
                              ),
                              SizedBox(height: 20),
                              
                              // Role
                              _buildProfileItem(
                                icon: Icons.admin_panel_settings,
                                label: 'Role',
                                value: _role,
                              ),
                              SizedBox(height: 20),
                              
                              // Password dengan toggle
                              _buildPasswordItem(),
                            ],
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 30),
                      
                      // Tombol Edit Profile
                      OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Fitur edit profile segera hadir'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        },
                        icon: Icon(Icons.edit),
                        label: Text('Edit Profile'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Color(0xFF0D47A1),
                          side: BorderSide(color: Color(0xFF0D47A1)),
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 15),
                      
                      // Tombol Logout
                      Logout(),
                      
                      SizedBox(height: 20),
                    ],
                  ),
                ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    String displayValue = value.isNotEmpty ? value : 'Belum diisi';
    bool isEmpty = value.isEmpty;
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Color(0xFF0D47A1).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 24,
            color: Color(0xFF0D47A1),
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 5),
              Text(
                displayValue,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isEmpty ? FontWeight.normal : FontWeight.w600,
                  color: isEmpty ? Colors.grey[400] : Colors.black87,
                  fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordItem() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Color(0xFF0D47A1).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.lock_outline,
            size: 24,
            color: Color(0xFF0D47A1),
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Password',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Text(
                    _showPassword ? '(Tersembunyi)' : '••••••••',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },
                    child: Icon(
                      _showPassword ? Icons.visibility_off : Icons.visibility,
                      size: 20,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}