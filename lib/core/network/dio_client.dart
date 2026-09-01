import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../constants/app_constants.dart';
import 'firebase_auth_interceptor.dart';
import 'mock_payment_interceptor.dart';

/// Shared Dio client for mock payment only (Spark — no Cloud Functions).
///
/// Do **not** use Dio for Firestore — use the Firebase SDK.
Dio createDioClient({
  String? baseUrl,
  FirebaseAuth? firebaseAuth,
  Duration mockPaymentDelay = const Duration(milliseconds: 500),
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? AppConstants.mockPaymentBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: const {
        Headers.contentTypeHeader: Headers.jsonContentType,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    ),
  );

  if (firebaseAuth != null) {
    dio.interceptors.add(FirebaseAuthInterceptor(firebaseAuth));
  }
  dio.interceptors.add(MockPaymentInterceptor(delay: mockPaymentDelay));
  return dio;
}
