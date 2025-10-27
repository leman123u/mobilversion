// lib/features/users/data/users_api.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_client.dart';
import 'user.dart';

final usersApiProvider = Provider<UsersApi>((ref) {
  return UsersApi(ref.read(dioProvider));
});

class UsersApi {
  UsersApi(this._dio);
  final Dio _dio;

  // Backend-də uyğun path: lazım olsa dəyiş
  static const String _basePath = '/api/v1/users';

  Future<List<User>> fetchAll() async {
    final res = await _dio.get(_basePath);
    final list = (res.data as List)
        .map((e) => User.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<User> create(User u) async {
    // ⬇️ Create zamanı id göndərməmək üçün toCreateJson() istifadə edirik
    final res = await _dio.post(_basePath, data: u.toCreateJson());
    return User.fromJson(res.data as Map<String, dynamic>);
  }
}
