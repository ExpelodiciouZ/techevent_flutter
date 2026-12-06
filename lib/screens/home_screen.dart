
import 'package:flutter/material.dart';

import 'detail_screen.dart';
import 'posts_screen.dart';
import '../features/posts/posts_dependencies.dart';
import '../widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  final PostsDependencies dependencies;

  const HomeScreen({
    super.key,
    required this.dependencies,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechEvent Indonesia'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Katalog Event Edukasi',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          EventCard(
            namaEvent: 'Seminar Teknologi 2026',
            kategoriEvent: 'Seminar',
            hargaEvent: 'Rp50.000',
            icon: Icons.computer,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    namaEvent: 'Seminar Teknologi 2026',
                    hargaEvent: 'Rp50.000',
                  ),
                ),
              );
            },
          ),

          EventCard(
            namaEvent: 'Workshop Flutter Dasar',
            kategoriEvent: 'Workshop',
            hargaEvent: 'Rp75.000',
            icon: Icons.phone_android,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    namaEvent: 'Workshop Flutter Dasar',
                    hargaEvent: 'Rp75.000',
                  ),
                ),
              );
            },
          ),

          EventCard(
            namaEvent: 'Webinar Kecerdasan Buatan',
            kategoriEvent: 'Webinar',
            hargaEvent: 'Gratis',
            icon: Icons.smart_toy,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    namaEvent: 'Webinar Kecerdasan Buatan',
                    hargaEvent: 'Gratis',
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          const Text(
            'Fitur Tambahan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.cloud_sync),
              ),
              title: const Text('API & Offline-First'),
              subtitle: const Text(
                'Lihat postingan, buat data, dan sinkronisasi offline.',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostsScreen(
                      dependencies: dependencies,
                    ),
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
