import 'package:flutter/material.dart';
import '../main.dart'; // Untuk akses global isDarkMode

class InputDataPage extends StatefulWidget {
  const InputDataPage({super.key});

  @override
  State<InputDataPage> createState() => _InputDataPageState();
}

class _InputDataPageState extends State<InputDataPage> {
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  String? _nim;
  String? _name;
  String? _errorText;

  void _showData() {
    final nim = _nimController.text.trim();
    final name = _nameController.text.trim();

    if (nim.isEmpty || name.isEmpty) {
      setState(() {
        _errorText = 'NIM dan Nama tidak boleh kosong!';
      });
      return;
    }

    setState(() {
      _nim = nim;
      _name = name;
      _errorText = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Data berhasil ditampilkan!'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _clearData() {
    setState(() {
      _nimController.clear();
      _nameController.clear();
      _nim = null;
      _name = null;
      _errorText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode, // Mengikuti state global dark mode
      builder: (context, isDark, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Input Data'),
            backgroundColor: isDark ? Colors.black : Colors.blue,
          ),
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/background.jpeg'), // Ubah sesuai dengan path gambar Anda
                fit: BoxFit.cover, // Gambar memenuhi layar
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3), // Efek gelap di atas gambar
                  BlendMode.darken,
                ),
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Form Container
                      Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(15),
                        color: isDark ? Colors.grey[850]!.withOpacity(0.8) : Colors.white.withOpacity(0.8),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: isDark ? Colors.grey[850]!.withOpacity(0.8) : Colors.white.withOpacity(0.8),
                          ),
                          child: Column(
                            children: [
                              TextField(
                                controller: _nimController,
                                decoration: InputDecoration(
                                  labelText: 'Masukkan NIM',
                                  labelStyle: TextStyle(
                                      color: isDark ? Colors.white : Colors.black),
                                  errorText: _errorText,
                                  border: const OutlineInputBorder(),
                                ),
                                style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black),
                              ),
                              const SizedBox(height: 20),
                              TextField(
                                controller: _nameController,
                                decoration: InputDecoration(
                                  labelText: 'Masukkan Nama',
                                  labelStyle: TextStyle(
                                      color: isDark ? Colors.white : Colors.black),
                                  border: const OutlineInputBorder(),
                                ),
                                style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Buttons
                      ElevatedButton(
                        onPressed: _showData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue, // Tetap biru
                          foregroundColor: Colors.white, // Tetap putih
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 30),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Tampilkan Data'),
                      ),
                      if (_nim != null && _name != null) ...[
                        const SizedBox(height: 20),
                        Material(
                          elevation: 5,
                          borderRadius: BorderRadius.circular(10),
                          color: isDark ? Colors.grey[800]!.withOpacity(0.8) : Colors.grey[200]!.withOpacity(0.8),
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              children: [
                                Text(
                                  'NIM: $_nim',
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Nama: $_name',
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
