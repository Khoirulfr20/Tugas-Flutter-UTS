import 'package:flutter/material.dart';

class DetailKrsPage extends StatelessWidget {
  const DetailKrsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'Detail KRS',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Card Matakuliah 1 - Mobile Programming
            _MatakuliahCard(
              matakuliah: 'Mobile Programming',
              dosen: 'Syepry Maulana Husain, S.Kom, MTI',
              waktu: 'Senin, 08:30 - 10:00 WIB',
              ruang: 'Ruang A12.7',
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF5E35B1), // Purple
                  Color(0xFFAB47BC), // Light Purple
                  Color(0xFFEC407A), // Pink
                ],
              ),
            ),

            SizedBox(height: 16),

            // Card Matakuliah 2 - Analisis dan Perancangan Sistem Informasi
            _MatakuliahCard(
              matakuliah: 'Analisis dan Perancangan\nSistem Informasi',
              dosen: 'Yani Sugiani, M.Kom',
              waktu: 'Senin, 08:30 - 10:00 WIB',
              ruang: 'Ruang A12.7',
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFA726), // Orange
                  Color(0xFFFF7043), // Deep Orange
                  Color(0xFFEC407A), // Pink
                ],
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Widget untuk Matakuliah Card
class _MatakuliahCard extends StatelessWidget {
  final String matakuliah;
  final String dosen;
  final String waktu;
  final String ruang;
  final Gradient gradient;

  const _MatakuliahCard({
    Key? key,
    required this.matakuliah,
    required this.dosen,
    required this.waktu,
    required this.ruang,
    required this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              size: 32,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 16),

          // Nama Matakuliah
          Text(
            matakuliah,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),

          const SizedBox(height: 20),

          // Info Container
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Waktu
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        waktu,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Ruangan
                Row(
                  children: [
                    Icon(
                      Icons.room,
                      size: 16,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        ruang,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                  ],
                ),

                const Divider(height: 24),

                // Nama Dosen
                Text(
                  dosen,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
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
