import 'package:flutter/material.dart';
import '../widgets/page_template.dart';

class NilaiPage extends StatelessWidget {
  const NilaiPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data nilai mahasiswa
    final List<Map<String, String>> grades = [
      {
        'No': '1',
        'Kode': 'TI126',
        'Mata Kuliah': 'Database Client Server',
        'SKS': '4',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '2',
        'Kode': 'TI128',
        'Mata Kuliah': 'Management Information System ',
        'SKS': '2',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '8',
      },
      {
        'No': '3',
        'Kode': 'TI122',
        'Mata Kuliah': 'Network Operating System',
        'SKS': '2',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '4',
        'Kode': 'TI124',
        'Mata Kuliah': 'Mobile Programming I',
        'SKS': '4',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '5',
        'Kode': 'TI123',
        'Mata Kuliah': 'English For Special Purpose 1',
        'SKS': '2',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '6',
        'Kode': 'TI127',
        'Mata Kuliah': 'Web Programming',
        'SKS': '4',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '7',
        'Kode': 'TI125',
        'Mata Kuliah': 'Enterprise Resource Planning',
        'SKS': '2',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
      {
        'No': '8',
        'Kode': 'TI125',
        'Mata Kuliah': 'System Design Analisys',
        'SKS': '4',
        'Nilai Huruf': 'A',
        'Bobot': '4',
        'Mutu': '12',
      },
    ];

    return PageTemplate(
      title: 'Nilai',
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tabel Nilai
            Card(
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
                    headingRowColor: MaterialStateColor.resolveWith(
                            (states) => Colors.blue.shade100),
                    columns: const [
                      DataColumn(label: Text('No', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Kode', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Mata Kuliah', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('SKS', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Nilai Huruf', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Bobot', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Mutu', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: grades.map((item) {
                      return DataRow(cells: [
                        DataCell(Text(item['No'] ?? '-')),
                        DataCell(Text(item['Kode'] ?? '-')),
                        DataCell(Text(item['Mata Kuliah'] ?? '-')),
                        DataCell(Text(item['SKS'] ?? '-')),
                        DataCell(Text(item['Nilai Huruf'] ?? '-')),
                        DataCell(Text(item['Bobot'] ?? '-')),
                        DataCell(Text(item['Mutu'] ?? '-')),
                      ]);
                    }).toList(),
                  ),
                ),
              ),
            ),

            // Statistik Nilai
            const SizedBox(height: 20),
            Row(
              children: const [
                Expanded(
                  child: StatisticCard(
                    title: 'Jumlah SKS',
                    value: '24',
                    icon: Icons.book,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: StatisticCard(
                    title: 'IPS',
                    value: '4.00',
                    icon: Icons.star_rate,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: const [
                Expanded(
                  child: StatisticCard(
                    title: 'Mata Kuliah',
                    value: '8',
                    icon: Icons.class_,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: StatisticCard(
                    title: 'IPK',
                    value: '3.78',
                    icon: Icons.grade,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatisticCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}