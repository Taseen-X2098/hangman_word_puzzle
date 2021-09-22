import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum NetworkState { loading, connected, disconnected, notPermitted }

class NetworkCubit extends Cubit<NetworkState> {
  late StreamSubscription _connectivityStreamSubscription;

  NetworkCubit() : super(NetworkState.loading) {
    final connectivity = Connectivity();
    connectivity.checkConnectivity().then(emitConnectivity);
    _connectivityStreamSubscription =
        connectivity.onConnectivityChanged.listen(emitConnectivity);
  }

  void emitConnectivity(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      emit(NetworkState.disconnected);
    } else {
      emit(NetworkState.connected);
    }
  }

  @override
  Future<void> close() {
    _connectivityStreamSubscription.cancel();
    return super.close();
  }
}
