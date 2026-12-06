
import '../../domain/entities/post.dart';
import '../../domain/entities/create_post_result.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_data_source.dart';
import '../datasources/post_remote_data_source.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;
  final PostLocalDataSource localDataSource;

  PostRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<Post>> getPosts() async {
    try {
      // Coba mengambil data terbaru dari API.
      final remotePosts = await remoteDataSource.getPosts();

      // Simpan hasil API sebagai cache lokal.
      await localDataSource.cachePosts(remotePosts);

      return remotePosts;
    } catch (_) {
      // Jika gagal, tampilkan data dari cache.
      final cachedPosts = await localDataSource.getCachedPosts();

      if (cachedPosts.isNotEmpty) {
        return cachedPosts;
      }

      rethrow;
    }
  }

  @override
  Future<CreatePostResult> createPost({
    required String title,
    required String body,
  }) async {
    try {
      // Coba mengirim postingan ke API.
      final createdPost = await remoteDataSource.createPost(
        title: title,
        body: body,
      );

      return CreatePostResult(
        post: createdPost,
        status: CreatePostStatus.sent,
      );
    } catch (_) {
      // Jika gagal, masukkan postingan ke antrean offline.
      await localDataSource.addPendingPost(
        title: title,
        body: body,
      );

      // Buat objek sementara untuk ditampilkan di aplikasi.
      final queuedPost = Post(
        id: DateTime.now().millisecondsSinceEpoch,
        userId: 1,
        title: title,
        body: body,
      );

      return CreatePostResult(
        post: queuedPost,
        status: CreatePostStatus.queued,
      );
    }
  }

  @override
  Future<int> pendingCount() {
    return localDataSource.getPendingCount();
  }

  @override
  Future<void> syncPendingPosts() async {
    final pendingPosts = await localDataSource.getPendingPosts();

    if (pendingPosts.isEmpty) return;

    final remainingPosts = <Map<String, dynamic>>[];

    for (final post in pendingPosts) {
      try {
        await remoteDataSource.createPost(
          title: post['title'] as String,
          body: post['body'] as String,
        );
      } catch (_) {
        // Simpan kembali postingan yang gagal dikirim.
        remainingPosts.add(post);
      }
    }

    await localDataSource.savePendingPosts(remainingPosts);
  }
}
