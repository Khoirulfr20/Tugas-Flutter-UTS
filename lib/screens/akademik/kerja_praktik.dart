import 'package:flutter/material.dart';

class KerjaPraktik extends StatelessWidget {
  const KerjaPraktik({super.key});

  Widget buildStep(String title, String date, bool isDone) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDone ? Colors.black : Colors.grey,
        ),
      ),
      subtitle: Text(
        date,
        style: TextStyle(
          color: isDone ? Colors.black : Colors.grey,
        ),
      ),
      trailing: Icon(
        isDone ? Icons.check_circle : Icons.radio_button_unchecked,
        color: isDone ? Colors.green : Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/logo.png"), // ganti logo kamu
              radius: 15,
            ),
            SizedBox(width: 8),
            Text("SIAKAD FT", style: TextStyle(color: Colors.black)),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.account_circle, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                image: DecorationImage(
                  image: AssetImage("assets/bg_kp.png"), // background kerja praktik
                  fit: BoxFit.cover,
                  opacity: 0.3,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Kerja Praktik",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  SizedBox(height: 4),
                  Text("Status Progres: DAFTAR JUDUL",
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Detail data
            const Text("JUDUL KERJA PRAKTEK",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            const Text(
              "Analisa dan Perancangan Aplikasi Sistem Akademik Berbasis Mobile",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            const Text("TEMPAT PENELITIAN",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            const Text(
              "Fakultas Teknik Universitas Muhammadiyah Tangerang",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            const Text("ALAMAT PENELITIAN",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            const Text(
              "Jalan Perintis Kemerdekaan I Cikokol Tangerang",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            const Text("PEMBIMBING",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            const Text(
              "Syepyr Maulana Husairi, S.Kom, M.TI",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const Divider(height: 30),

            // Step progress
            buildStep("Pendaftaran Judul", "29-10-2024", true),
            buildStep("Verifikasi Keuangan", "", true),
            buildStep("Verifikasi Akademik", "", false),
            buildStep("Penentuan Pembimbing", "", false),
            buildStep("Verifikasi Akademik", "", false),
          ],
        ),
      ),
    );
  }
}
