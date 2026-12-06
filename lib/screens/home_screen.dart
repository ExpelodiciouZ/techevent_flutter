import 'package:flutter/material.dart';

import '../features/posts/posts_dependencies.dart';
import '../widgets/custom_card.dart';
import 'detail_screen.dart';
import 'posts_screen.dart';

class HomeScreen extends StatelessWidget {
  final PostsDependencies dependencies;
  const HomeScreen({super.key, required this.dependencies});
  void _openDetail(
    BuildContext context, {
    required String namaEvent,
    required String hargaEvent,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DetailScreen(namaEvent: namaEvent, hargaEvent: hargaEvent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TechEvent Indonesia',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Informasi',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'TechEvent Indonesia',
                applicationVersion: '1.0.0',
                applicationLegalese: 'Aplikasi katalog event edukasi.',
              );
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [scheme.primary, scheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TEMUKAN PENGALAMAN BARU',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Jelajahi Event\nTeknologi & Edukasi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Temukan kegiatan untuk belajar, berkembang, '
                  'dan terhubung dengan komunitas.',
                  style: TextStyle(color: Colors.white, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'Katalog Event Edukasi',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Pilih kegiatan yang menarik untuk kamu ikuti.',
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          EventCard(
            namaEvent: 'Seminar Teknologi 2026',
            kategoriEvent: 'Seminar',
            hargaEvent: 'Rp50.000',
            icon: Icons.computer,
            onPressed: () => _openDetail(
              context,
              namaEvent: 'Seminar Teknologi 2026',
              hargaEvent: 'Rp50.000',
            ),
          ),
          EventCard(
            namaEvent: 'Workshop Flutter Dasar',
            kategoriEvent: 'Workshop',
            hargaEvent: 'Rp75.000',
            icon: Icons.phone_android,
            onPressed: () => _openDetail(
              context,
              namaEvent: 'Workshop Flutter Dasar',
              hargaEvent: 'Rp75.000',
            ),
          ),
          EventCard(
            namaEvent: 'Webinar Kecerdasan Buatan',
            kategoriEvent: 'Webinar',
            hargaEvent: 'Gratis',
            icon: Icons.smart_toy,
            onPressed: () => _openDetail(
              context,
              namaEvent: 'Webinar Kecerdasan Buatan',
              hargaEvent: 'Gratis',
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Fitur Aplikasi',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: scheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.cloud_sync, color: scheme.onPrimaryContainer),
              ),
              title: const Text(
                'API & Offline-First',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                'Lihat postingan, buat data, dan sinkronisasi offline.',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PostsScreen(dependencies: dependencies),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
