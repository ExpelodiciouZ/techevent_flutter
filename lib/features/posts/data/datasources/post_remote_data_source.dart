
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post_model.dart';

class PostRemoteDataSource {
  final http.Client client;

  PostRemoteDataSource(this.client);

  static const String baseUrl =
      'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> getPosts() async {
    final response = await client.get(
      Uri.parse('$baseUrl/posts'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map(
            (item) => PostModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    }

    throw Exception(
      'Gagal mengambil data: ${response.statusCode}',
    );
  }

  Future<PostModel> createPost({
    required String title,
    required String body,
  }) async {
    final response = await client.post(
      Uri.parse('$baseUrl/posts'),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'title': title,
        'body': body,
        'userId': 1,
      }),
    );

    if (response.statusCode == 201) {
      return PostModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }

    throw Exception(
      'Gagal membuat postingan: ${response.statusCode}',
    );
  }
}
