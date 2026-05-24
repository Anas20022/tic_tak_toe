import 'dart:async';

class StopwatchTimer {
  int _totalSeconds = 0;
  Timer? _timer;
  void Function(int minutes, int seconds)? onTick; // callback عند كل ثانية

  StopwatchTimer({this.onTick});

  // ابدأ العداد
  void start() {
    _timer?.cancel(); // تأكد من إلغاء أي Timer شغال
    _totalSeconds = 0; //
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      _totalSeconds++;
      if (onTick != null) {
        int minutes = _totalSeconds ~/ 60;
        int seconds = _totalSeconds % 60;
        onTick!(minutes, seconds);
      }
    });
  }

  // أوقف العداد مؤقتاً
  void stop() {
    _timer?.cancel();
  }

  // أعد العداد للصفر
  void reset() {
    stop();
    _totalSeconds = 0;
    if (onTick != null) onTick!(0, 0);
  }

  // احصل على الوقت الحالي كـ دقائق وثواني
  String get time {
    int minutes = _totalSeconds ~/ 60;
    int seconds = _totalSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  bool get isRunning => _timer?.isActive ?? false;
}