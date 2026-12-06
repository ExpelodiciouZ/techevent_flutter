
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/post_model.dart';

class PostLocalDataSource {
  final SharedPreferences preferences;

  PostLocalDataSource(this.preferences);

  static const String _cachedPostsKey = 'cached_posts';
  static const String _pendingPostsKey = 'pending_posts';

  // Menyimpan daftar postingan ke cache lokal.
  Future<void> cachePosts(List<PostModel> posts) async {
    final jsonList = posts.map((post) => post.toJson()).toList();

    await preferences.setString(
      _cachedPostsKey,
      jsonEncode(jsonList),
    );
  }

  // Mengambil daftar postingan dari cache lokal.
  Future<List<PostModel>> getCachedPosts() async {
    final cachedData = preferences.getString(_cachedPostsKey);

    if (cachedData == null) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(cachedData);

    return jsonList
        .map(
          (item) => PostModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  // Menambahkan postingan ke antrean offline.
  Future<void> addPendingPost({
    required String title,
    required String body,
  }) async {
    final pendingPosts = await getPendingPosts();

    pendingPosts.add({
      'title': title,
      'body': body,
      'userId': 1,
    });

    await preferences.setString(
      _pendingPostsKey,
      jsonEncode(pendingPosts),
    );
  }

  // Mengambil seluruh postingan yang masih menunggu sinkronisasi.
  Future<List<Map<String, dynamic>>> getPendingPosts() async {
    final pendingData = preferences.getString(_pendingPostsKey);

    if (pendingData == null) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(pendingData);

    return jsonList
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  // Menghapus antrean setelah proses sinkronisasi berhasil.
  Future<void> savePendingPosts(
    List<Map<String, dynamic>> posts,
  ) async {
    await preferences.setString(
      _pendingPostsKey,
      jsonEncode(posts),
    );
  }

  // Menghitung jumlah postingan yang menunggu sinkronisasi.
  Future<int> getPendingCount() async {
    final pendingPosts = await getPendingPosts();
    return pendingPosts.length;
  }
}
