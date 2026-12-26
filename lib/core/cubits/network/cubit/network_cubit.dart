import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'network_state.dart';

class NetworkCubit extends Cubit<NetworkState> {
  StreamSubscription<InternetStatus>? _internetSub;
  Timer? _debounceTimer;

  NetworkCubit() : super(const NetworkState.initializing()) {
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(milliseconds: 300));

    await _checkAndEmitStatus();

    _internetSub = InternetConnection().onStatusChange.listen((status) async {
      // Debounce to avoid rapid transient status changes
      _debounceTimer?.cancel();
      _debounceTimer = Timer(const Duration(milliseconds: 800), () async {
        await _checkAndEmitStatus();
      });
    });
  }

  Future<void> _checkAndEmitStatus() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    final type = connectivityResult.isNotEmpty
        ? _mapConnectivityToType(connectivityResult.first)
        : "none";

    final hasInternet = await InternetConnection().hasInternetAccess;

    final newState = hasInternet && type != "none"
        ? NetworkState.connected(type)
        : const NetworkState.disconnected();

    // Avoid emitting the same state to prevent duplicate SnackBars
    if (state.runtimeType != newState.runtimeType ||
        (state is Connected && (state as Connected).connectionType != type)) {
      emit(newState);
    }
  }

  static String _mapConnectivityToType(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.mobile:
        return "mobile";
      case ConnectivityResult.wifi:
        return "wifi";
      default:
        return "none";
    }
  }

  @override
  Future<void> close() async {
    await _internetSub?.cancel();
    _debounceTimer?.cancel();
    return super.close();
  }

  Future<void> checkNetwork() async {
    await _checkAndEmitStatus();
  }
}
