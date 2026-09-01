import 'package:connectivity_plus/connectivity_plus.dart';

/// Online/offline for checkout pay (7.8). Not the Phase 10 global banner.
abstract class ConnectivityObserver {
  Stream<bool> watchOnline();
}

/// Never emits — callers keep their default (online). Useful in tests.
class AlwaysOnlineObserver implements ConnectivityObserver {
  const AlwaysOnlineObserver();

  @override
  Stream<bool> watchOnline() => const Stream.empty();
}

class ConnectivityPlusObserver implements ConnectivityObserver {
  ConnectivityPlusObserver({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Stream<bool> watchOnline() {
    return Stream<bool>.multi((listener) async {
      try {
        listener.add(_isOnline(await _connectivity.checkConnectivity()));
      } catch (_) {
        listener.add(true);
      }
      final sub = _connectivity.onConnectivityChanged.listen(
        (results) => listener.add(_isOnline(results)),
        onError: listener.addError,
      );
      listener
        ..onPause = sub.pause
        ..onResume = sub.resume
        ..onCancel = sub.cancel;
    });
  }

  static bool _isOnline(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }
}
