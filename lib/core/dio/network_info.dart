import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfo {
  Future<bool> getInternetStatus() async {
    bool isConnected = false;
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.mobile) {
      isConnected = true;
    } else if (connectivityResult == ConnectivityResult.wifi) {
      isConnected = true;
    }

    return isConnected;
  }
}
