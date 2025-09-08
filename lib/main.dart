//MODUL 2

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Row and Column - Tugas Praktikum'),
        ),
        body: const Center(
          child: GridDuaKaliDua(),
        ),
      ),
    );
  }
}

// Widget kustom: Kotak dengan icon hati merah dan teks di bawahnya
class KotakCustom extends StatelessWidget {
  final Color warna;
  final String label;

  const KotakCustom({
    super.key,
    required this.warna,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: warna,
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// Susunan grid 2x2 pakai Row + Column (mirip latihan dasar, tapi disesuaikan)
class GridDuaKaliDua extends StatelessWidget {
  const GridDuaKaliDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            KotakCustom(warna: Colors.blue, label: "Kotak 1"),
            SizedBox(width: 15),
            KotakCustom(warna: Colors.green, label: "Kotak 2"),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            KotakCustom(warna: Colors.orange, label: "Kotak 3"),
            SizedBox(width: 15),
            KotakCustom(warna: Colors.purple, label: "Kotak 4"),
          ],
        ),
      ],
    );
  }
}
