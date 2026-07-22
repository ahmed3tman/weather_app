import 'package:connectivity_plus/connectivity_plus.dart';

/// Network checker to determine internet status.
class NetworkChecker {
  final Connectivity _connectivity;

  NetworkChecker({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  /// Returns true if there is an active internet connection.
  Future<bool> get isConnected async {
    final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
    if (results.isEmpty) return false;
    final ConnectivityResult primaryResult = results.first;
    return primaryResult != ConnectivityResult.none;
  }
}
