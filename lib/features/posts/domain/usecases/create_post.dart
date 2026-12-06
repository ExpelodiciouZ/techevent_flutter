import '../entities/create_post_result.dart';
import '../repositories/post_repository.dart';

class CreatePost {
  final PostRepository repository;

  CreatePost(this.repository);

  Future<CreatePostResult> call({
    required String title,
    required String body,
  }) {
    return repository.createPost(
      title: title,
      body: body,
    );
  }
}