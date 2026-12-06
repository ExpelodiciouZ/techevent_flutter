
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../core/network/connectivity_service.dart';
import 'data/datasources/post_local_data_source.dart';
import 'data/datasources/post_remote_data_source.dart';
import 'data/repositories/post_repository_impl.dart';
import 'domain/repositories/post_repository.dart';
import 'domain/usecases/get_posts.dart';
import 'domain/usecases/create_post.dart';
import 'domain/usecases/sync_pending_posts.dart';

class PostsDependencies {
  late final ConnectivityService connectivityService;
  late final PostRepository repository;

  late final GetPosts getPosts;
  late final CreatePost createPost;
  late final SyncPendingPosts syncPendingPosts;

  PostsDependencies._();

  static Future<PostsDependencies> create() async {
    final dependencies = PostsDependencies._();

    final sharedPreferences =
        await SharedPreferences.getInstance();

    final httpClient = http.Client();

    dependencies.connectivityService = ConnectivityService();

    final remoteDataSource =
        PostRemoteDataSource(httpClient);

    final localDataSource =
        PostLocalDataSource(sharedPreferences);

    dependencies.repository = PostRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    dependencies.getPosts =
        GetPosts(dependencies.repository);

    dependencies.createPost =
        CreatePost(dependencies.repository);

    dependencies.syncPendingPosts =
        SyncPendingPosts(dependencies.repository);

    return dependencies;
  }
}
