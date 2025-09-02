import 'package:flutter/material.dart';
import '../widgets/page_template.dart';
import '../main.dart'; // Untuk akses isDarkMode dan selectedLanguage

class PengaturanPage extends StatelessWidget {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageTemplate(
      title: 'Pengaturan',
      content: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.indigo),
            title: const Text('Notifikasi'),
            trailing: Switch(value: true, onChanged: (bool value) {}),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.color_lens, color: Colors.indigo),
            title: const Text('Tema Gelap'),
            trailing: ValueListenableBuilder<bool>(
              valueListenable: isDarkMode,
              builder: (context, isDark, _) {
                return Switch(
                  value: isDark,
                  onChanged: (value) {
                    isDarkMode.value = value;
                  },
                );
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language, color: Colors.indigo),
            title: const Text('Bahasa'),
            trailing: ValueListenableBuilder<String>(
              valueListenable: selectedLanguage,
              builder: (context, language, _) {
                return Text(language);
              },
            ),
            onTap: () {
              _showLanguageDialog(context);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.security, color: Colors.indigo),
            title: const Text('Privasi dan Keamanan'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PrivasiKeamananPage(),
                ),
              );
            },
          ),
          const Divider(),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Indonesia'),
                onTap: () {
                  selectedLanguage.value = 'Indonesia';
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                title: const Text('English'),
                onTap: () {
                  selectedLanguage.value = 'English';
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class PrivasiKeamananPage extends StatelessWidget {
  const PrivasiKeamananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageTemplate(
      title: 'Privasi dan Keamanan',
      content: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.indigo),
            title: const Text('Ubah Kata Sandi'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UbahKataSandiPage(),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.visibility, color: Colors.indigo),
            title: const Text('Kelola Privasi'),
            onTap: () {
              // Tambahkan aksi untuk kelola privasi
            },
          ),
        ],
      ),
    );
  }
}

class UbahKataSandiPage extends StatelessWidget {
  const UbahKataSandiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageTemplate(
      title: 'Ubah Kata Sandi',
      content: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Kata Sandi Lama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Kata Sandi Baru',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Tambahkan logika untuk ubah kata sandi
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}