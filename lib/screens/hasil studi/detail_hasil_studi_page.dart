import 'package:flutter/material.dart';

class DetailHasilStudiPage extends StatelessWidget {
  const DetailHasilStudiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> mataKuliah = [
      {"nama": "Algoritma Pemrogramman", "nilai": "A"},
      {"nama": "Kalkulus 1", "nilai": "B"},
      {"nama": "Arsitektur dan Organisasi Komputer", "nilai": "A"},
      {"nama": "Pengantar Teknologi Informasi", "nilai": "B"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail KHS",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        itemCount: mataKuliah.length,
        itemBuilder: (context, index) {
          final mk = mataKuliah[index];
          final nilai = mk["nilai"] ?? "-";

          // warna nilai
          Color nilaiColor =
              (nilai == "A") ? Colors.green : Colors.blueGrey;

          return ListTile(
            title: Text(mk["nama"]!),
            trailing: Text(
              nilai,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: nilaiColor,
                fontSize: 16,
              ),
            ),
          );
        },
      ),
    );
  }
}
