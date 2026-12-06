
import 'post.dart';

enum CreatePostStatus {
  sent,
  queued,
}

class CreatePostResult {
  final Post post;
  final CreatePostStatus status;

  const CreatePostResult({
    required this.post,
    required this.status,
  });
}
