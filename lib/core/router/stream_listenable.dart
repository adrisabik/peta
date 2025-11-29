import 'dart:async';
import 'package:flutter/foundation.dart';

class StreamListenable extends ChangeNotifier {
  StreamSubscription<dynamic>? _subscription;

  StreamListenable(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
