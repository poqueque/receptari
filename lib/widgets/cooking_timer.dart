import 'dart:async';

import 'package:flutter/material.dart';
import 'package:receptari/services/notifications.dart';
import 'package:receptari/styles/app_styles.dart';

class CookingTimer extends StatefulWidget {
  const CookingTimer({super.key, required this.minutes, required this.title});

  final int minutes;
  final String title;

  @override
  State<CookingTimer> createState() => _CookingTimerState();
}

class _CookingTimerState extends State<CookingTimer> {
  late int secondsLeft;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    secondsLeft = widget.minutes * 60;
  }

  @override
  void dispose() {
    debugPrint("dispose");
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (secondsLeft ~/ 60).toString().padLeft(2, "0");
    final seconds = (secondsLeft % 60).toString().padLeft(2, "0");

    return Row(
      mainAxisAlignment: .center,
      children: [
        Icon(Icons.alarm, size: 32, color: AppStyles.primary),
        AppStyles.smallSeparator,
        Text(
          "$minutes:$seconds",
          style: TextStyle(
            fontSize: 32,
            color: AppStyles.primary,
            fontWeight: .bold,
          ),
        ),
        AppStyles.mediumSeparator,
        if (timer == null)
          IconButton.filled(
            onPressed: () {
              start();
            },
            icon: Icon(Icons.play_arrow),
          )
        else
          IconButton.filled(onPressed: () => stop(), icon: Icon(Icons.stop)),
      ],
    );
  }

  Future<void> start() async {
    await NotificationService.instance.requestPermissions();
    secondsLeft = widget.minutes * 60;
    if (!mounted) return;
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      secondsLeft--;
      if (secondsLeft == 0) {
        timer?.cancel();
        timer = null;
      }
      debugPrint("$secondsLeft");
      setState(() {});
    });
    setState(() {});
    await NotificationService.instance.scheduleTimer(secondsLeft, widget.title);
  }

  void stop() {
    timer?.cancel();
    timer = null;
    secondsLeft = widget.minutes * 60;
    NotificationService.instance.cancelTimer();
    setState(() {});
  }
}
