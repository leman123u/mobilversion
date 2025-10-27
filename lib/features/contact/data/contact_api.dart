import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_client.dart'; // səndə projects üçün işləyir
import 'contact_request.dart';

final contactApiProvider = Provider<ContactApi>((ref) {
  return ContactApi(ref.read(dioProvider));
});

class ContactApi {
  ContactApi(this._dio);
  final Dio _dio;

  // Backend-ində təkdir:
  static const String _basePath = '/api/v1/contact';

  Future<void> send(ContactRequest req) async {
    await _dio.post(
      _basePath,
      data: req.toJson(),
      options: Options(contentType: Headers.jsonContentType),
    );
  }
}
