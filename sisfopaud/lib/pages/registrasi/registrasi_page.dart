import 'package:flutter/material.dart';
import './submit_registrasi.dart';
import '../../api/api_service.dart'; // Sesuaikan path
import '../login/login_page.dart'; // Sesuaikan path jika perlu

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controllers untuk mengambil value dari TextField
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final ApiService _apiService = ApiService();
  
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Method untuk handle registrasi
  Future<void> _handleRegister() async {
    // Validasi input
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua field harus diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validasi email format
    if (!_emailController.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Format email tidak valid'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validasi password minimal 6 karakter
    if (_passwordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password minimal 6 karakter'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      var result = await _apiService.register(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
        _phoneController.text.trim(),
      );

      if (!mounted) return;

      if (result['success'] == true) {
        // Registrasi berhasil
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registrasi berhasil! Silakan login'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        // Tunggu sebentar agar user bisa lihat pesan sukses
        await Future.delayed(const Duration(seconds: 1));

        // Navigate ke halaman login
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed('/login');
        // Atau jika tidak pakai named route:
        // Navigator.of(context).pushReplacement(
        //   MaterialPageRoute(builder: (context) => LoginPage()),
        // );
        
      } else {
        // Registrasi gagal
        String errorMessage = result['message'] ?? 'Registrasi gagal';
        
        // Jika ada error validasi dari backend
        if (result['errors'] != null) {
          var errors = result['errors'] as Map;
          errorMessage = errors.values.first[0]; // Ambil error pertama
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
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
      appBar: AppBar(
        title: const Text(
          'Registrasi Akun',
          style: TextStyle(
            color: Colors.blueAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          children: [
            Image.asset(
              'assets/img/register-logo.jpg',
              height: 300,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 20),

            // Nama Lengkap TextField
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                prefixIcon: Icon(Icons.account_circle_outlined),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 15),

            // Email TextField
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email_outlined),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 15),

            // No. HP TextField
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "No. HP",
                prefixIcon: Icon(Icons.phone),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 15),

            // Password TextField dengan show/hide
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                prefixIcon: const Icon(Icons.lock_outlined),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 15),

            // Submit Button
            SubmitRegistrasi(
              onPressed: _handleRegister,
              isLoading: _isLoading,
            ),
            const SizedBox(height: 15),

            // Link ke Login
            //Row(
             // mainAxisAlignment: MainAxisAlignment.center,
             // children: [
             //   Text(
             //     'Sudah punya akun? ',
             //     style: TextStyle(color: Colors.grey[600]),
             //   ),
             //   TextButton(
             //     onPressed: _isLoading
             //         ? null
             //         : () {
             //         Navigator.of(context).pushAndRemoveUntil(
             //         MaterialPageRoute(builder: (context) => LoginPage()),
             //         (route) => false,
             //       );
             //     },
             //     child: const Text(
             //       'Login',
             //       style: TextStyle(fontWeight: FontWeight.bold),
             //     ),
             //   ),
             // ],
            //),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}