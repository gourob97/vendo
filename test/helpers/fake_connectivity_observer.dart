import 'package:vendo/core/network/connectivity_observer.dart';

/// Test double for checkout 7.8.
class FakeConnectivityObserver implements ConnectivityObserver {
  FakeConnectivityObserver([this._online = const Stream.empty()]);

  final Stream<bool> _online;

  @override
  Stream<bool> watchOnline() => _online;
}
