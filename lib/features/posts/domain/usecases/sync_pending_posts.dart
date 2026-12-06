import '../repositories/post_repository.dart';

class SyncPendingPosts {
  final PostRepository repository;

  SyncPendingPosts(this.repository);

  Future<void> call() {
    return repository.syncPendingPosts();
  }
}