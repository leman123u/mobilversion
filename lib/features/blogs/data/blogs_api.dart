// lib/features/blogs/data/blogs_api.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_client.dart';
import 'blog.dart';

final blogsApiProvider = Provider<BlogsApi>((ref) {
  return BlogsApi(ref.read(dioProvider));
});

class BlogsApi {
  BlogsApi(this._dio);
  final Dio _dio;

  // Səndə controller belədir: @RequestMapping("/api/v1/blog")
  static const String _basePath = '/api/v1/blog';

  Future<List<Blog>> fetchAll() async {
    final uri = _dio.options.baseUrl + _basePath;
    // debug üçün:
    // ignore: avoid_print
    print('GET $uri');
    final res = await _dio.get(_basePath);
    final list = (res.data as List)
        .map((e) => Blog.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<Blog> create(Blog b) async {
    final res = await _dio.post(_basePath, data: b.toCreateJson());
    return Blog.fromJson(res.data as Map<String, dynamic>);
  }
}
