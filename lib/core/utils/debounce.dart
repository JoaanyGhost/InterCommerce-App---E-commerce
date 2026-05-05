import 'dart:async';

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({required this.delay});

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

class Throttler {
  final Duration delay;
  Timer? _timer;
  bool _canExecute = true;

  Throttler({required this.delay});

  void call(void Function() action) {
    if (_canExecute) {
      action();
      _canExecute = false;
      _timer = Timer(delay, () {
        _canExecute = true;
      });
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}
