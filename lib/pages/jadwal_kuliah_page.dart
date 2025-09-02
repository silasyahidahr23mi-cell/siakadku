import 'package:flutter/material.dart';
import '../widgets/page_template.dart';

class JadwalKuliahPage extends StatelessWidget {
  const JadwalKuliahPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data jadwal kuliah
    final List<Map<String, String>> schedule = [
      {
        'Hari': 'Senin',
        'Waktu': '10:00 - 11:40',
        'Matkul': 'Enterprise Resource Planning',
        'Dosen': 'Zen Munawar, S.T, S.Kom., M.Kom.',
        'Ruang': 'Lab Programming',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Senin',
        'Waktu': '13:00 - 16:40',
        'Matkul': 'System Design Analisys',
        'Dosen': 'Zen Munawar, S.T, S.Kom., M.Kom.',
        'Ruang': 'Lab Programming',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Selasa',
        'Waktu': '08:00 - 11:40',
        'Matkul': 'Web Programming',
        'Dosen': 'Rony Setiawan, M.Kom.',
        'Ruang': 'Lab Programming',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Selasa',
        'Waktu': '13:00 - 14:40',
        'Matkul': 'English For Special Purpose',
        'Dosen': 'Gina Yulistiati, SH., M.SI.',
        'Ruang': 'A.3.9',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Rabu',
        'Waktu': '08:00 - 11:40',
        'Matkul': 'Mobile Programming',
        'Dosen': 'Roro Santi, S.T., M.Kom.',
        'Ruang': 'Lab Multimedia',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Kamis',
        'Waktu': '10:00 - 11:40',
        'Matkul': 'Manajement Information System',
        'Dosen': 'Herru Soerjono, S.Kom., M.M.',
        'Ruang': 'Lab Multimedia',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Kamis',
        'Waktu': '13:00 - 14:40',
        'Matkul': 'Network Operating System',
        'Dosen': 'Bambang Suprayogi, SE., M.SI.',
        'Ruang': 'Lab Office',
        'Kelas': 'MI231',
      },
      {
        'Hari': 'Jumat',
        'Waktu': '08:00 - 11:40',
        'Matkul': 'Database Client Server',
        'Dosen': 'Agus Salim, S.Kom., M.Kom',
        'Ruang': 'Lab Programming',
        'Kelas': 'MI231',
      },
    ];

    return PageTemplate(
      title: 'Jadwal Kuliah',
      content: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
        margin: const EdgeInsets.all(10),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor:
              MaterialStateColor.resolveWith((states) => Colors.blue), // Header biru
              columns: const [
                DataColumn(
                  label: Text(
                    'Hari',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Tulisan putih
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Waktu',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Mata Kuliah',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Dosen',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Ruang',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Kelas',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
              rows: schedule.map((item) {
                return DataRow(cells: [
                  DataCell(Text(item['Hari'] ?? '-')),
                  DataCell(Text(item['Waktu'] ?? '-')),
                  DataCell(Text(item['Matkul'] ?? '-')),
                  DataCell(Text(item['Dosen'] ?? '-')),
                  DataCell(Text(item['Ruang'] ?? '-')),
                  DataCell(Text(item['Kelas'] ?? '-')),
                ]);
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}