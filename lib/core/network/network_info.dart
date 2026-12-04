import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class NetworkInfo {
  ///This method tells us if were connected to the network or not
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final InternetConnection internetConnectionChecker;
  new(this.internetConnectionChecker);

  @override
  Future<bool> get isConnected => internetConnectionChecker.hasInternetAccess;
}
