import 'package:flutter/material.dart';
import '../../api/api_service.dart';

class AdminPendaftaranPage extends StatefulWidget {
  const AdminPendaftaranPage({super.key});

  @override
  State<AdminPendaftaranPage> createState() => _AdminPendaftaranPageState();
}

class _AdminPendaftaranPageState extends State<AdminPendaftaranPage> {
  final ApiService _apiService = ApiService();
  
  bool _isLoading = true;
  List<dynamic> _pendaftarans = [];
  String _errorMessage = '';
  String _selectedFilter = 'all'; // all, pending, approved, rejected

  @override
  void initState() {
    super.initState();
    _loadPendaftaran();
  }

  Future<void> _loadPendaftaran() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      var result = await _apiService.getAllPendaftaran();
      
      if (result['success']) {
        setState(() {
          _pendaftarans = result['data'];
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = result['message'];
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Terjadi kesalahan: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _updateStatus(int id, String status, String nama) async {
    String statusText = status == 'approved' ? 'Diterima' : 'Ditolak';
    
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi Status'),
        content: Text('Ubah status pendaftaran "$nama" menjadi $statusText?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: status == 'approved' ? Colors.green : Colors.red,
            ),
            child: Text('Ya', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      var result = await _apiService.updateStatusPendaftaran(id, status);
      
      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status berhasil diupdate'),
            backgroundColor: Colors.green,
          ),
        );
        _loadPendaftaran();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deletePendaftaran(int id, String nama) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus pendaftaran "$nama"?'),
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

    if (confirm == true) {
      var result = await _apiService.deletePendaftaran(id);
      
      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Pendaftaran berhasil dihapus'),
            backgroundColor: Colors.green,
          ),
        );
        _loadPendaftaran();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  List<dynamic> get filteredPendaftaran {
    if (_selectedFilter == 'all') {
      return _pendaftarans;
    }
    return _pendaftarans.where((p) => p['status'] == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0D47A1),
        title: const Text(
          'MANAJEMEN PENDAFTARAN',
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
            icon: Icon(Icons.refresh),
            onPressed: _loadPendaftaran,
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 60, color: Colors.red),
                      SizedBox(height: 15),
                      Text(_errorMessage),
                      SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: _loadPendaftaran,
                        child: Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    // Filter Tabs
                    Container(
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            _buildFilterChip('Semua', 'all'),
                            SizedBox(width: 10),
                            _buildFilterChip('Pending', 'pending'),
                            SizedBox(width: 10),
                            _buildFilterChip('Diterima', 'approved'),
                            SizedBox(width: 10),
                            _buildFilterChip('Ditolak', 'rejected'),
                          ],
                        ),
                      ),
                    ),
                    
                    // List
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: _loadPendaftaran,
                        child: filteredPendaftaran.isEmpty
                            ? Center(
                                child: Text(
                                  'Belum ada pendaftaran',
                                  style: TextStyle(fontSize: 16),
                                ),
                              )
                            : ListView.builder(
                                padding: EdgeInsets.all(20),
                                itemCount: filteredPendaftaran.length,
                                itemBuilder: (context, index) {
                                  var pendaftaran = filteredPendaftaran[index];
                                  return _buildPendaftaranCard(pendaftaran);
                                },
                              ),
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    bool isSelected = _selectedFilter == value;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF0D47A1) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildPendaftaranCard(dynamic pendaftaran) {
    String status = pendaftaran['status'];
    Color statusColor;
    String statusText;
    IconData statusIcon;
    
    switch (status) {
      case 'approved':
        statusColor = Color(0xFF43A047);
        statusText = 'DITERIMA';
        statusIcon = Icons.check_circle;
        break;
      case 'rejected':
        statusColor = Color(0xFFE53935);
        statusText = 'DITOLAK';
        statusIcon = Icons.cancel;
        break;
      default:
        statusColor = Color(0xFFFF6F00);
        statusText = 'PENDING';
        statusIcon = Icons.pending;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [statusColor, statusColor.withOpacity(0.7)],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Row(
              children: [
                Icon(statusIcon, color: Colors.white, size: 24),
                SizedBox(width: 10),
                Text(
                  statusText,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Spacer(),
                Text(
                  'ID: ${pendaftaran['id']}',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          
          // Content
          Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, size: 20, color: Colors.grey[600]),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nama Siswa',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            pendaftaran['nama_lengkap'],
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.email, size: 20, color: Colors.grey[600]),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Email Orang Tua',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            pendaftaran['email_ortu'],
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.phone, size: 20, color: Colors.grey[600]),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'No. HP Orang Tua',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            pendaftaran['no_hp_ortu'],
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Divider(),
                
                // Actions
                if (status == 'pending')
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _updateStatus(
                            pendaftaran['id'],
                            'approved',
                            pendaftaran['nama_lengkap'],
                          ),
                          icon: Icon(Icons.check, size: 18),
                          label: Text('Terima'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF43A047),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _updateStatus(
                            pendaftaran['id'],
                            'rejected',
                            pendaftaran['nama_lengkap'],
                          ),
                          icon: Icon(Icons.close, size: 18),
                          label: Text('Tolak'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFE53935),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                
                if (status != 'pending')
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _updateStatus(
                            pendaftaran['id'],
                            'pending',
                            pendaftaran['nama_lengkap'],
                          ),
                          icon: Icon(Icons.refresh, size: 18),
                          label: Text('Reset ke Pending'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Color(0xFF0D47A1),
                            side: BorderSide(color: Color(0xFF0D47A1)),
                            padding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _deletePendaftaran(
                      pendaftaran['id'],
                      pendaftaran['nama_lengkap'],
                    ),
                    icon: Icon(Icons.delete, size: 18),
                    label: Text('Hapus Pendaftaran'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: BorderSide(color: Colors.red),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}