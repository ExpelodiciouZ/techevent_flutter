
import '../entities/post.dart';
import '../entities/create_post_result.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts();

  Future<CreatePostResult> createPost({
    required String title,
    required String body,
  });

  Future<int> pendingCount();

  Future<void> syncPendingPosts();
}
