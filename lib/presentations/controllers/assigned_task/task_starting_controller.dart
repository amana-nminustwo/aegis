import 'dart:async';
import 'package:get/get.dart';

class TaskStartingController extends GetxController {
  final countdown = 3.obs;
  final timerText = '00:00:00'.obs;
  final showGo = false.obs;
  final isCountdownComplete = false.obs;
  Timer? _countdownTimer;
  Timer? _stopwatchTimer;
  final startTime = DateTime.now().obs;
  final elapsedTime = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();
    _startCountdown();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 1) {
        countdown.value--;
      } else if (countdown.value == 1) {
        countdown.value--;
        showGo.value = true;
        timer.cancel();
        Future.delayed(const Duration(seconds: 1), () {
          isCountdownComplete.value = true;
          _startTimer();
        });
      }
    });
  }

  void _startTimer() {
    startTime.value = DateTime.now();
    _stopwatchTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final elapsed = DateTime.now().difference(startTime.value);
      elapsedTime.value = elapsed;
      final hours = elapsed.inHours.toString().padLeft(2, '0');
      final minutes = (elapsed.inMinutes % 60).toString().padLeft(2, '0');
      final seconds = (elapsed.inSeconds % 60).toString().padLeft(2, '0');
      timerText.value = '$hours:$minutes:$seconds';
    });
  }

  String getFormattedTime() {
    final hours = elapsedTime.value.inHours.toString().padLeft(2, '0');
    final minutes = (elapsedTime.value.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (elapsedTime.value.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    _stopwatchTimer?.cancel();
    super.onClose();
  }
}
