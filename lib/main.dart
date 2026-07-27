import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injector.dart';
import 'core/firebase/firebase_bootstrap.dart';

/// App entry point — like `main()` / `Application.onCreate` / `@main`.
///
/// Order: binding → Firebase → Kiwi → [runApp].
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FirebaseBootstrap.init();
  configureDependencies();

  runApp(const VendoApp());
}
