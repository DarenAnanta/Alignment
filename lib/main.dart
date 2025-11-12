import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Biarkan `debugShowCheckedModeBanner` bernilai true agar banner "DEBUG"
      // di pojok kanan atas muncul, persis seperti di gambar.
      // debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Memberi sedikit warna latar belakang seperti di gambar
        backgroundColor: const Color(0xFFFFF9F9),
        body: WeatherScreen(),
      ),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  // Fungsi bantuan untuk membuat setiap kolom ramalan cuaca agar tidak mengulang kode
  Widget _buildForecastColumn(String day, IconData icon, String temp) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          day,
          style: const TextStyle(fontSize: 18, color: Colors.black54),
        ),
        const SizedBox(height: 12),
        Icon(
          icon,
          size: 36,
          color: Colors.black87,
        ),
        const SizedBox(height: 12),
        Text(
          temp,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Teks Nama Kota
          const Text(
            'Malang',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),

          // Teks Temperatur Utama
          const Text(
            '25°',
            style: TextStyle(
              fontSize: 120,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 40),

          // Baris untuk Ramalan 3 Hari
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildForecastColumn('Minggu', Icons.wb_sunny, '20°C'),
              _buildForecastColumn('Senin', Icons.grain, '23°C'),
              _buildForecastColumn('Selasa', Icons.cloud_outlined, '22°C'),
            ],
          ),
        ],
      ),
    );
  }
}