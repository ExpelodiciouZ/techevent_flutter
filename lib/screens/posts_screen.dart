
import 'dart:async';

import 'package:flutter/material.dart';

import '../features/posts/posts_dependencies.dart';
import '../features/posts/domain/entities/post.dart';

class PostsScreen extends StatefulWidget {
  final PostsDependencies dependencies;

  const PostsScreen({
    super.key,
    required this.dependencies,
  });

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  List<Post> posts = [];

  bool isLoading = false;
  bool isOnline = true;
  int pendingCount = 0;

  StreamSubscription<bool>? connectivitySubscription;

  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {
    isOnline = await widget.dependencies
        .connectivityService.isConnected();

    connectivitySubscription = widget.dependencies
        .connectivityService.onStatusChange.listen((online) {
      if (!mounted) return;

      setState(() {
        isOnline = online;
      });

      if (online) {
        _syncPendingPosts();
        _loadPosts();
      }
    });

    await _loadPosts();
    await _updatePendingCount();
  }

  Future<void> _loadPosts() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result = await widget.dependencies.getPosts();

      if (!mounted) return;

      setState(() {
        posts = result;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil postingan: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _updatePendingCount() async {
    final count = await widget.dependencies.repository.pendingCount();

    if (!mounted) return;

    setState(() {
      pendingCount = count;
    });
  }

  Future<void> _syncPendingPosts() async {
    try {
      await widget.dependencies.syncPendingPosts();

      await _updatePendingCount();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sinkronisasi postingan selesai.'),
        ),
      );
    } catch (e) {
      debugPrint('Sinkronisasi gagal: $e');
    }
  }

  Future<void> _showCreatePostDialog() async {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Buat Postingan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Judul',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bodyController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Isi postingan',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isEmpty ||
                    bodyController.text.trim().isEmpty) {
                  return;
                }

                Navigator.pop(dialogContext, true);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    if (result != true) {
      titleController.dispose();
      bodyController.dispose();
      return;
    }

    try {
      final response = await widget.dependencies.createPost(
        title: titleController.text.trim(),
        body: bodyController.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        if (response.status.name == 'queued') {
          pendingCount++;
        } else {
          posts.insert(0, response.post);
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            response.status.name == 'sent'
                ? 'Postingan berhasil dikirim.'
                : 'Offline: postingan disimpan dalam antrean.',
          ),
        ),
      );

      await _updatePendingCount();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal membuat postingan: $e'),
        ),
      );
    } finally {
      titleController.dispose();
      bodyController.dispose();
    }
  }

  @override
  void dispose() {
    connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Postingan'),
        actions: [
          IconButton(
            onPressed: _loadPosts,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreatePostDialog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: isOnline ? Colors.green : Colors.red,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  isOnline ? Icons.wifi : Icons.wifi_off,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Text(
                  isOnline ? 'Online' : 'Offline',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  'Antrean: $pendingCount',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading && posts.isEmpty
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : posts.isEmpty
                    ? const Center(
                        child: Text('Belum ada data postingan.'),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadPosts,
                        child: ListView.builder(
                          physics:
                              const AlwaysScrollableScrollPhysics(),
                          itemCount: posts.length,
                          itemBuilder: (context, index) {
                            final post = posts[index];

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: ListTile(
                                title: Text(
                                  post.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(post.body),
                                leading: CircleAvatar(
                                  child: Text('${post.id}'),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
