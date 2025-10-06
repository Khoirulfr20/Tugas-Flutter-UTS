import 'package:flutter/material.dart';

class DetailInformasiPage extends StatelessWidget {
  final String judul;
  final String tanggal;

  const DetailInformasiPage({
    super.key,
    required this.judul,
    required this.tanggal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              judul,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text("Tanggal: $tanggal"),
            const SizedBox(height: 20),
            const Text(
              "lorem ipsum dolor sit amet, consectetur adipiscing elit.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
