import 'package:flutter/material.dart';

import '../widgets/custom_button.dart';

class DetailScreen extends StatelessWidget {
  final String namaEvent;
  final String hargaEvent;
  const DetailScreen({
    super.key,
    required this.namaEvent,
    required this.hargaEvent,
  });
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Event')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [scheme.primary, scheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.event_available,
              size: 82,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            namaEvent,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.sell_outlined, color: scheme.primary),
              const SizedBox(width: 8),
              Text(
                hargaEvent,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Tentang Event',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ikuti kegiatan edukasi dan teknologi untuk menambah '
            'wawasan, memperluas relasi, serta mengenal perkembangan '
            'teknologi terkini.',
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 24),
          CustomButton(
            text: 'Daftar Event',
            icon: Icons.event_available,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Informasi pendaftaran belum tersedia.'),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          CustomButton(
            text: 'Kembali ke Beranda',
            icon: Icons.arrow_back,
            isOutlined: true,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
