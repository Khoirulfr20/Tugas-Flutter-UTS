import 'package:flutter/material.dart';
import 'package:siakad_app/screens/infomasi/informasi_page.dart';
import 'package:siakad_app/screens/hasil studi/hasil_studi_page.dart';
import 'package:siakad_app/screens/krs/krs_page.dart';
import 'package:siakad_app/screens/pembayaran/pembayaran_page.dart';
import 'package:siakad_app/screens/akademik/tugas_akhir_page.dart';
import 'package:siakad_app/screens/profile/profile_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/logo.png',
          ),
        ),
        title: const Text(
          "SIAKAD FT",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.blue),
            onPressed: () {
              // Bisa ditambahkan navigasi ke halaman notifikasi
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.blue),
            onPressed: () {
              // Navigasi ke halaman Profile
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // gambar gedung di bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/gedung.png",
              fit: BoxFit.contain,
            ),
          ),

          // tombol menu di kanan
          Positioned(
            right: 10,
            top: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildMenuButton("Informasi", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InformasiPage(),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                _buildMenuButton("Kartu Rencana Studi", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const KrsPage(),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                _buildMenuButton("Hasil Studi", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HasilStudiPage(),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                _buildMenuButton("Pembayaran", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PembayaranPage(),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                _buildMenuButton("Tugas Akhir", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TugasAkhirPage(),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}
