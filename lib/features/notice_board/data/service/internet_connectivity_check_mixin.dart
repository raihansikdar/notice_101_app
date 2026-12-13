import 'package:connectivity_plus/connectivity_plus.dart';

mixin InternetConnectivityCheckMixin {
  Future<void> internetConnectivityCheck() async {
    final connectivity = Connectivity();
    final List<ConnectivityResult> connectivityResult = await connectivity
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      throw Exception('Internet connection lost');
    }
  }
}
