import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_client.dart';
import 'project.dart';

final projectsApiProvider = Provider<ProjectsApi>((ref) {
  return ProjectsApi(ref.read(dioProvider));
});

class ProjectsApi {
  ProjectsApi(this._dio);
  final Dio _dio;

  Future<List<Project>> fetch() async {
    // Base URL: http://10.0.2.2:8081  (Env.apiBaseUrl)
    // Backend path: /api/v1/projects
    final res = await _dio.get('/api/v1/projects');
    final list = (res.data as List)
        .map((e) => Project.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
