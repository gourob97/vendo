import 'package:dio/dio.dart';

/// Shared Dio client for Cloud Functions / mock payment only.
///
/// Do **not** use Dio for Firestore — use the Firebase SDK.
Dio createDioClient({String? baseUrl}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? '',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: const {
        Headers.contentTypeHeader: Headers.jsonContentType,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    ),
  );

  // Auth interceptor (Firebase ID token) lands in Phase 1+.
  return dio;
}
