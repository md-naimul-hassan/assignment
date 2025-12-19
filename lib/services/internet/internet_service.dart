import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../utils/app_utils.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_string.dart';
import '../../utils/log/app_log.dart';

class InternetService {
  static final Connectivity _connectivity = Connectivity();
  static StreamSubscription<List<ConnectivityResult>>? _subscription;
  static bool _isFirstCheck = true;
  static bool _hasInternet = true;

  static bool get hasInternet => _hasInternet;

  /// Start listening
  static void startListening() {
    _subscription = _connectivity.onConnectivityChanged.listen(
      _handleConnectivityChange,
    );
  }

  /// Stop listening
  static void stopListening() {
    _subscription?.cancel();
    _subscription = null;
  }

  static void _handleConnectivityChange(List<ConnectivityResult> results) {
    _updateConnectionStatus(results, message: "_handleConnectivityChange");
  }

  /// Update connection status and show message
  static void _updateConnectionStatus(
    List<ConnectivityResult> results, {
    String message = "",
  }) {
    final isOffline = results.contains(ConnectivityResult.none);

    appLog("Internet Status: ${isOffline ? "Offline" : "Online"}, $message");

    _hasInternet = !isOffline;

    if (_isFirstCheck) {
      if (isOffline) {
        Utils.toastMessage(
          AppString.youAreCurrentlyOffline,
          backgroundColor: AppColors.red,
          textColor: AppColors.white,
        );
      }
    } else {
      Utils.toastMessage(
        isOffline
            ? AppString.youAreCurrentlyOffline
            : AppString.yourInternetConnectionIsRestored,
        backgroundColor: isOffline ? AppColors.red : AppColors.green,
        textColor: AppColors.white,
      );
    }

    _isFirstCheck = false;
  }
}
