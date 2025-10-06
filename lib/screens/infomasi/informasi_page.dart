import 'package:flutter/material.dart';
import 'package:siakad_app/screens/dashboard/dashboard_page.dart';
import 'package:siakad_app/screens/profile/profile_page.dart';
import 'detail_informasi.dart';

class InformasiPage extends StatelessWidget {
  const InformasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> informasiList = [
      {"judul": "Informasi 2", "tanggal": "20 Oktober 2024"},
      {"judul": "Informasi 1", "tanggal": "18 Oktober 2024"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/logo.png', // pastikan sudah ada di pubspec.yaml
          ),
        ),
        title: InkWell(
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const DashboardPage()),
              (route) => false,
            );
          },
          child: const Text(
            "SIAKAD FT",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.blue),
            onPressed: () {},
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
      body: ListView.builder(
        itemCount: informasiList.length,
        itemBuilder: (context, index) {
          final info = informasiList[index];
          return ListTile(
            title: Text(info["judul"]!),
            subtitle: Text(info["tanggal"]!),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailInformasiPage(
                    judul: info["judul"]!,
                    tanggal: info["tanggal"]!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
