import 'package:flutter/material.dart';

import '../../../../core/di/firestore_smoke_tester.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/firebase/firebase_bootstrap.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';

/// Phase 0 Home tab — placeholders + Firebase / Firestore smoke diagnostics.
class HomePlaceholderPage extends StatefulWidget {
  const HomePlaceholderPage({super.key});

  @override
  State<HomePlaceholderPage> createState() => _HomePlaceholderPageState();
}

class _HomePlaceholderPageState extends State<HomePlaceholderPage> {
  bool _runningSmoke = false;
  String? _smokeSummary;

  Future<void> _runSmokeTest() async {
    if (!FirebaseBootstrap.isReady) {
      setState(() {
        _smokeSummary = FirebaseBootstrap.errorMessage ??
            'Firebase not configured. Run flutterfire configure.';
      });
      return;
    }

    setState(() {
      _runningSmoke = true;
      _smokeSummary = null;
    });

    final tester = injector.resolve<FirestoreSmokeTester>();
    final result = await tester.readSampleProduct();

    if (!mounted) return;

    final summary = switch (result) {
      FirestoreSmokeOk(:final data) =>
        'OK — read products/smoke_test: $data',
      FirestoreSmokeMissing(:final docId) =>
        'Connected, but products/$docId missing. Seed it in Firestore console.',
      FirestoreSmokeFailed(:final message) => 'Failed: $message',
    };

    setState(() {
      _runningSmoke = false;
      _smokeSummary = summary;
    });

    if (result is FirestoreSmokeOk) {
      AppSnackBar.show(context, message: 'Firestore smoke test passed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final firebaseLabel = switch (FirebaseBootstrap.status) {
      FirebaseInitStatus.ready => 'Firebase: ready',
      FirebaseInitStatus.notConfigured => 'Firebase: not configured',
      FirebaseInitStatus.failed => 'Firebase: init failed',
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        children: [
          Text('Phase 0 scaffold', style: theme.textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.stackSm),
          Text(
            'Catalog content lands in Phase 2. Use this tab to verify wiring.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.stackMd),
          Card(
            child: ListTile(
              leading: Icon(
                FirebaseBootstrap.isReady
                    ? Icons.cloud_done_outlined
                    : Icons.cloud_off_outlined,
              ),
              title: Text(firebaseLabel),
              subtitle: FirebaseBootstrap.errorMessage != null
                  ? Text(FirebaseBootstrap.errorMessage!)
                  : const Text('Auth · Firestore · Storage · FCM registered in Kiwi when ready.'),
            ),
          ),
          const SizedBox(height: AppSpacing.stackMd),
          AppPrimaryButton(
            label: _runningSmoke ? 'Running…' : 'Run Firestore smoke test',
            onPressed: _runningSmoke ? null : _runSmokeTest,
          ),
          if (_smokeSummary != null) ...[
            const SizedBox(height: AppSpacing.stackMd),
            Text(_smokeSummary!, style: theme.textTheme.bodySmall),
          ],
          const SizedBox(height: AppSpacing.stackLg),
          Text('Shared widgets preview', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.stackMd),
          const SizedBox(
            height: 220,
            child: AppProductGridSkeleton(itemCount: 2),
          ),
          const SizedBox(height: AppSpacing.stackMd),
          SizedBox(
            height: 280,
            child: AppErrorView(
              onRetry: () => AppSnackBar.show(
                context,
                message: 'Retry tapped (demo)',
                actionLabel: 'OK',
                onAction: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
