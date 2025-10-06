import 'package:flutter/material.dart';
import 'package:siakad_app/screens/dashboard/dashboard_page.dart';
import 'package:siakad_app/screens/profile/profile_page.dart';
import 'detail_hasil_studi_page.dart';

class HasilStudiPage extends StatelessWidget {
  const HasilStudiPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk daftar semester
    final List<Map<String, dynamic>> semesterList = [
      {"semester": "Semester 1", "status": "Aktif", "ipk": 3.8},
      {"semester": "Semester 2", "status": "Aktif", "ipk": 3.62},
      {"semester": "Semester 3", "status": "Aktif", "ipk": 3.38},
      {"semester": "Semester 4", "status": "Aktif", "ipk": 3.76},
      {"semester": "Semester 5", "status": "Aktif", "ipk": 3.56},
      {"semester": "Semester 6", "status": "Cuti Kuliah", "ipk": 0.0},
      {"semester": "Semester 7", "status": "Aktif", "ipk": 0.0},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo.png'), // logo aplikasi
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card untuk total MK & IPK
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.amber],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        "Total Mata Kuliah",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "112",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "IPK",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "3.52",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Semua Semester",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

            // Daftar semester
            Expanded(
              child: ListView.builder(
                itemCount: semesterList.length,
                itemBuilder: (context, index) {
                  final semester = semesterList[index];
                  final ipk = semester["ipk"] as double;

                  // warna status IPK
                  Color ipkColor;
                  if (ipk == 0.0) {
                    ipkColor = Colors.redAccent;
                  } else {
                    ipkColor = Colors.green;
                  }

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(
                        semester["semester"],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(semester["status"]),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: ipkColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          ipk.toStringAsFixed(2),
                          style: TextStyle(
                            color: ipkColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      onTap: () {
                        if (semester["semester"] == "Semester 1") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const DetailHasilStudiPage(),
                            ),
                          );
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
