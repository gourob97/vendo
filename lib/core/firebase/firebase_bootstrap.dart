import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../firebase_options.dart';
import '../constants/app_constants.dart';

/// Result of attempting Firebase initialization at app start.
enum FirebaseInitStatus {
  /// [DefaultFirebaseOptions] present and [Firebase.initializeApp] succeeded.
  ready,

  /// Placeholder options — run `flutterfire configure`.
  notConfigured,

  /// Options exist but init failed (bad project, network, etc.).
  failed,
}

/// Owns one-shot Firebase setup and reports status for diagnostics / smoke UI.
abstract final class FirebaseBootstrap {
  static FirebaseInitStatus status = FirebaseInitStatus.notConfigured;
  static String? errorMessage;

  static bool get isReady => status == FirebaseInitStatus.ready;

  static Future<void> init() async {
    if (!kFirebaseOptionsConfigured) {
      status = FirebaseInitStatus.notConfigured;
      errorMessage =
          'Firebase options missing. Run: dart pub global activate flutterfire_cli && flutterfire configure';
      debugPrint(errorMessage);
      return;
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Offline persistence for Firestore (ARCHITECTURE.md §9 / §16).
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
      );

      await _initGoogleSignIn();

      status = FirebaseInitStatus.ready;
      errorMessage = null;
    } catch (e, st) {
      status = FirebaseInitStatus.failed;
      errorMessage = e.toString();
      debugPrint('Firebase init failed: $e\n$st');
    }
  }

  static Future<void> _initGoogleSignIn() async {
    try {
      await GoogleSignIn.instance.initialize(
        serverClientId: AppConstants.googleWebClientId,
        clientId: defaultTargetPlatform == TargetPlatform.iOS
            ? AppConstants.googleIosClientId
            : null,
      );
    } catch (e) {
      debugPrint('Google Sign-In initialize failed: $e');
    }
  }
}
