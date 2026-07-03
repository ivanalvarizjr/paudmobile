import 'package:flutter/material.dart';
import '../../api/api_service.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  final ApiService _apiService = ApiService();

  bool _isLoading = true;
  List<dynamic> _users = [];
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    if (!mounted) return; // ✅ CHECK mounted

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      var result = await _apiService.getAllUsers();

      if (!mounted) return; // ✅ CHECK mounted setelah async

      if (result['success']) {
        setState(() {
          _users = result['data'];
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = result['message'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return; // ✅ CHECK mounted

      setState(() {
        _errorMessage = 'Terjadi kesalahan: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteUser(int userId, String userName) async {
    // ✅ Simpan context sebelum async
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    bool? confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Konfirmasi Hapus'),
            content: Text(
              'Apakah Anda yakin ingin menghapus user "$userName"?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: Text('Hapus', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
    );

    if (confirm == true && mounted) {
      // ✅ CHECK mounted
      try {
        var result = await _apiService.deleteUser(userId);

        if (!mounted) return; // ✅ CHECK mounted setelah async

        if (result['success']) {
          scaffoldMessenger.showSnackBar(
            SnackBar(
              content: Text('User berhasil dihapus'),
              backgroundColor: Colors.green,
            ),
          );
          _loadUsers();
        } else {
          scaffoldMessenger.showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        if (!mounted) return; // ✅ CHECK mounted

        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showAddUserDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final phoneController = TextEditingController();
    String selectedRole = 'user';
    bool _obscurePassword = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (dialogContext) => StatefulBuilder(
            builder:
                (context, setDialogState) => Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 5,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: 500),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header
                        Container(
                          padding: EdgeInsets.all(25),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.person_add_rounded,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Tambah User Baru',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Lengkapi data pengguna',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.close, color: Colors.white),
                                onPressed: () => Navigator.pop(dialogContext),
                              ),
                            ],
                          ),
                        ),

                        // Content
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: SingleChildScrollView(
                            padding: EdgeInsets.all(25),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Nama Lengkap
                                _buildModernTextField(
                                  controller: nameController,
                                  label: 'Nama Lengkap',
                                  hint: 'Masukkan nama lengkap',
                                  icon: Icons.person_rounded,
                                  iconColor: Color(0xFF0D47A1),
                                ),
                                SizedBox(height: 18),

                                // Email
                                _buildModernTextField(
                                  controller: emailController,
                                  label: 'Email',
                                  hint: 'contoh@email.com',
                                  icon: Icons.email_rounded,
                                  iconColor: Color(0xFF0D47A1),
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                SizedBox(height: 18),

                                // No. HP
                                _buildModernTextField(
                                  controller: phoneController,
                                  label: 'No. HP',
                                  hint: '08xxxxxxxxxx (Opsional)',
                                  icon: Icons.phone_android_rounded,
                                  iconColor: Color(0xFF0D47A1),
                                  keyboardType: TextInputType.phone,
                                ),
                                SizedBox(height: 18),

                                // Password
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                    ),
                                  ),
                                  child: TextField(
                                    controller: passwordController,
                                    obscureText: _obscurePassword,
                                    decoration: InputDecoration(
                                      labelText: 'Password',
                                      labelStyle: TextStyle(
                                        color: Color(0xFF0D47A1),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      hintText: 'Minimal 6 karakter',
                                      hintStyle: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 14,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.lock_rounded,
                                        color: Color(0xFF0D47A1),
                                      ),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_off_rounded
                                              : Icons.visibility_rounded,
                                          color: Colors.grey[600],
                                        ),
                                        onPressed: () {
                                          setDialogState(() {
                                            _obscurePassword =
                                                !_obscurePassword;
                                          });
                                        },
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 18,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 18),

                                // Role Selector
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                    ),
                                  ),
                                  child: DropdownButtonFormField<String>(
                                    value: selectedRole,
                                    decoration: InputDecoration(
                                      labelText: 'Role Pengguna',
                                      labelStyle: TextStyle(
                                        color: Color(0xFF0D47A1),
                                        fontWeight: FontWeight.w500,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.admin_panel_settings_rounded,
                                        color: Color(0xFF0D47A1),
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 18,
                                      ),
                                    ),
                                    dropdownColor: Colors.white,
                                    items: [
                                      DropdownMenuItem(
                                        value: 'user',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.person,
                                              color: Color(0xFF0D47A1),
                                              size: 20,
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              'User',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: 'admin',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.shield_rounded,
                                              color: Color(0xFFFF6F00),
                                              size: 20,
                                            ),
                                            SizedBox(width: 10),
                                            Text(
                                              'Admin',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      setDialogState(() {
                                        selectedRole = value!;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(height: 25),

                                // Buttons
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed:
                                            () => Navigator.pop(dialogContext),
                                        style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 15,
                                          ),
                                          side: BorderSide(
                                            color: Colors.grey[400]!,
                                            width: 1.5,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Batal',
                                          style: TextStyle(
                                            color: Colors.grey[700],
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      flex: 2,
                                      child: ElevatedButton(
                                        onPressed:
                                            () => _handleAddUser(
                                              dialogContext,
                                              nameController,
                                              emailController,
                                              passwordController,
                                              phoneController,
                                              selectedRole,
                                            ),
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 15,
                                          ),
                                          backgroundColor: Color(0xFF0D47A1),
                                          elevation: 2,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.check_circle_rounded,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              'Tambah User',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ),
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color iconColor,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: iconColor, fontWeight: FontWeight.w500),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          prefixIcon: Icon(icon, color: iconColor),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }

  // ✅ Pisahkan handler untuk menghindari nested context issues
  Future<void> _handleAddUser(
    BuildContext dialogContext,
    TextEditingController nameController,
    TextEditingController emailController,
    TextEditingController passwordController,
    TextEditingController phoneController,
    String selectedRole,
  ) async {
    // Validasi
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(dialogContext).showSnackBar(
        SnackBar(content: Text('Harap isi semua field yang wajib')),
      );
      return;
    }

    // ✅ Simpan references SEBELUM async operations
    final navigator = Navigator.of(dialogContext);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Tutup dialog
    navigator.pop();

    try {
      var result = await _apiService.addUser(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text.isEmpty ? '' : phoneController.text,
        role: selectedRole,
      );

      if (!mounted) return; // ✅ CHECK mounted setelah async

      if (result['success']) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text('User berhasil ditambahkan'),
            backgroundColor: Colors.green,
          ),
        );
        _loadUsers();
      } else {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Gagal menambahkan user'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return; // ✅ CHECK mounted

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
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
          'MANAJEMEN USER',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [IconButton(icon: Icon(Icons.refresh), onPressed: _loadUsers)],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddUserDialog,
        backgroundColor: Color(0xFF0D47A1),
        icon: Icon(Icons.add, color: Colors.white),
        label: Text('Tambah User', style: TextStyle(color: Colors.white)),
      ),
      body:
          _isLoading
              ? Center(child: CircularProgressIndicator())
              : _errorMessage.isNotEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 60, color: Colors.red),
                    SizedBox(height: 15),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(_errorMessage, textAlign: TextAlign.center),
                    ),
                    SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: _loadUsers,
                      child: Text('Coba Lagi'),
                    ),
                  ],
                ),
              )
              : RefreshIndicator(
                onRefresh: _loadUsers,
                child:
                    _users.isEmpty
                        ? Center(child: Text('Belum ada user'))
                        : ListView.builder(
                          padding: EdgeInsets.all(20),
                          itemCount: _users.length,
                          itemBuilder: (context, index) {
                            var user = _users[index];
                            return _buildUserCard(user);
                          },
                        ),
              ),
    );
  }

  Widget _buildUserCard(dynamic user) {
    bool isAdmin = user['role'] == 'admin';

    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(15),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: isAdmin ? Color(0xFFFF6F00) : Color(0xFF0D47A1),
          child: Text(
            user['name'][0].toUpperCase(),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        title: Text(
          user['name'],
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5),
            Text(user['email']),
            if (user['phone'] != null && user['phone'].toString().isNotEmpty)
              Text(user['phone']),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isAdmin ? Color(0xFFFF6F00) : Color(0xFF0D47A1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isAdmin ? 'ADMIN' : 'USER',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
          onPressed: () => _deleteUser(user['id'], user['name']),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // ✅ Cleanup jika ada
    super.dispose();
  }
}
