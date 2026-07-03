import 'package:flutter/material.dart';
import '../../api/api_service.dart'; // ✅ DIPERBAIKI: Hapus .bak
import 'admin_users_page.dart';
import 'admin_pendaftaran_page.dart';
import '../welcome/welcome_page.dart';
import '../main_page.dart';
import 'logout.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final ApiService _apiService = ApiService();
  
  bool _isLoading = true;
  String _name = '';
  String _email = '';
  String _role = '';
  int _totalUsers = 0;
  int _totalAdmins = 0;
  int _totalRegularUsers = 0;
  int _totalPendaftaran = 0;
  int _pendingPendaftaran = 0;
  int _approvedPendaftaran = 0;
  int _rejectedPendaftaran = 0;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // ✅ Load user data - sesuai dengan response backend
      print('=== Loading User Data ===');
      var userResult = await _apiService.getUser();
      print('User Result: $userResult');
      
      if (userResult['success']) {
        // Backend mengembalikan data di 'user' bukan 'data'
        var userData = userResult['user'];
        setState(() {
          _name = userData['name']?.toString() ?? '';
          _email = userData['email']?.toString() ?? '';
          _role = userData['role']?.toString() ?? '';
        });
        print('User loaded: $_name ($_email) - Role: $_role');
      }

      // ✅ Load users statistics - sesuai dengan endpoint admin
      print('=== Loading Users Statistics ===');
      var usersResult = await _apiService.getAllUsers();
      print('Users Result: $usersResult');
      
      if (usersResult['success']) {
        var usersList = usersResult['data'] as List;
        
        // Hitung statistik users
        int totalAdmins = usersList.where((u) => u['role'] == 'admin').length;
        int totalRegularUsers = usersList.where((u) => u['role'] == 'user').length;
        
        setState(() {
          _totalUsers = usersList.length;
          _totalAdmins = totalAdmins;
          _totalRegularUsers = totalRegularUsers;
        });
        
        print('Total Users: $_totalUsers (Admin: $_totalAdmins, User: $_totalRegularUsers)');
      }

      // ✅ Load pendaftaran statistics - gunakan endpoint admin
      print('=== Loading Pendaftaran Statistics ===');
      var pendaftaranResult = await _apiService.adminGetAllPendaftaran();
      print('Pendaftaran Result: $pendaftaranResult');
      
      if (pendaftaranResult['success']) {
        var pendaftaranList = pendaftaranResult['data'] as List;
        
        // Hitung statistik pendaftaran berdasarkan status
        int pending = pendaftaranList.where((p) => p['status'] == 'pending').length;
        int approved = pendaftaranList.where((p) => p['status'] == 'approved').length;
        int rejected = pendaftaranList.where((p) => p['status'] == 'rejected').length;
        
        setState(() {
          _totalPendaftaran = pendaftaranList.length;
          _pendingPendaftaran = pending;
          _approvedPendaftaran = approved;
          _rejectedPendaftaran = rejected;
        });
        
        print('Total Pendaftaran: $_totalPendaftaran');
        print('Pending: $_pendingPendaftaran, Approved: $_approvedPendaftaran, Rejected: $_rejectedPendaftaran');
      }

      setState(() {
        _isLoading = false;
      });
      
      print('=== Data Loading Complete ===');
    } catch (e) {
      print('Error loading data: $e');
      setState(() {
        _isLoading = false;
        _errorMessage = 'Gagal memuat data: ${e.toString()}';
      });
      
      // Tampilkan error snackbar
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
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
          'DASHBOARD ADMIN',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadData,
            tooltip: 'Refresh Data',
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF0D47A1)),
                  SizedBox(height: 20),
                  Text('Memuat data dashboard...'),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadData,
              color: Color(0xFF0D47A1),
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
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
                              Icons.admin_panel_settings,
                              size: 60,
                              color: Colors.white,
                            ),
                            SizedBox(height: 15),
                            Text(
                              'Selamat Datang, Admin',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              _name.isNotEmpty ? _name : 'Administrator',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Statistics Cards
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Statistik Users',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 15),
                          
                          // Total Users Card
                          _buildStatCard(
                            icon: Icons.people,
                            title: 'Total Users',
                            value: _totalUsers.toString(),
                            subtitle: '$_totalAdmins Admin • $_totalRegularUsers User',
                            color: Color(0xFF0D47A1),
                            fullWidth: true,
                          ),
                          
                          SizedBox(height: 15),
                          
                          // Admin & Regular Users
                          Row(
                            children: [
                              Expanded(
                                child: _buildStatCard(
                                  icon: Icons.admin_panel_settings,
                                  title: 'Admin',
                                  value: _totalAdmins.toString(),
                                  color: Color(0xFFFF6F00),
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: _buildStatCard(
                                  icon: Icons.person,
                                  title: 'Regular User',
                                  value: _totalRegularUsers.toString(),
                                  color: Color(0xFF1976D2),
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 30),

                          // Pendaftaran Statistics
                          Text(
                            'Statistik Pendaftaran',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 15),
                          
                          // Total Pendaftaran
                          _buildStatCard(
                            icon: Icons.app_registration,
                            title: 'Total Pendaftaran',
                            value: _totalPendaftaran.toString(),
                            subtitle: '$_pendingPendaftaran Pending • $_approvedPendaftaran Approved • $_rejectedPendaftaran Rejected',
                            color: Color(0xFF43A047),
                            fullWidth: true,
                          ),
                          
                          SizedBox(height: 15),
                          
                          // Status Breakdown
                          Row(
                            children: [
                              Expanded(
                                child: _buildStatCard(
                                  icon: Icons.pending_actions,
                                  title: 'Pending',
                                  value: _pendingPendaftaran.toString(),
                                  color: Color(0xFFFF9800),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: _buildStatCard(
                                  icon: Icons.check_circle,
                                  title: 'Approved',
                                  value: _approvedPendaftaran.toString(),
                                  color: Color(0xFF4CAF50),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: _buildStatCard(
                                  icon: Icons.cancel,
                                  title: 'Rejected',
                                  value: _rejectedPendaftaran.toString(),
                                  color: Color(0xFFF44336),
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 30),

                          // Menu Cards
                          Text(
                            'Menu Manajemen',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 15),
                          _buildMenuCard(
                            icon: Icons.people_alt,
                            title: 'Manajemen User',
                            description: 'Kelola akun user, tambah dan hapus user',
                            color: Color(0xFF0D47A1),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AdminUsersPage(),
                                ),
                              ).then((_) => _loadData());
                            },
                          ),
                          SizedBox(height: 15),
                          _buildMenuCard(
                            icon: Icons.how_to_reg,
                            title: 'Manajemen Pendaftaran',
                            description: 'Kelola status pendaftaran siswa baru',
                            color: Color(0xFF43A047),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AdminPendaftaranPage(),
                                ),
                              ).then((_) => _loadData());
                            },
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

  Widget _buildDrawer() {
    return Drawer(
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
                  child: Icon(
                    Icons.admin_panel_settings,
                    size: 35,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  _name.isEmpty ? 'Admin' : _name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _email.isEmpty ? '' : _email,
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
            leading: Icon(Icons.dashboard, color: Color(0xFF0D47A1)),
            title: Text('Dashboard', style: TextStyle(fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.people, color: Color(0xFF0D47A1)),
            title: Text('Manajemen User', style: TextStyle(fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminUsersPage()),
              ).then((_) => _loadData());
            },
          ),
          ListTile(
            leading: Icon(Icons.app_registration, color: Color(0xFF0D47A1)),
            title: Text('Manajemen Pendaftaran', style: TextStyle(fontWeight: FontWeight.w500)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminPendaftaranPage()),
              ).then((_) => _loadData());
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Keluar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500)),
            onTap: () async {
              try {
                await _apiService.logout();
                if (mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => WelcomePage()),
                    (route) => false,
                  );
                }
              } catch (e) {
                print('Logout error: $e');
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error logout: ${e.toString()}'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
    required Color color,
    bool fullWidth = false,
  }) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          SizedBox(height: 15),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[500],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.white, size: 30),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}