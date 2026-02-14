import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomTimer extends StatefulWidget {
  final String startDate;
  final TextStyle textStyle;
  final bool? isShowDeadlineBottomSheet;
  const CustomTimer(
      {super.key,
      required this.startDate,
      required this.textStyle,
      this.isShowDeadlineBottomSheet});

  @override
  State<CustomTimer> createState() => _CustomTimerState();
}

class _CustomTimerState extends State<CustomTimer> {
  int remainingSeconds = 0;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    startTimers();
  }

  void startTimers() {
    print("widget.startDate ${widget.startDate}");
    remainingSeconds =
        calculateRemainingSeconds(int.tryParse(widget.startDate) ?? 0);
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        if (widget.isShowDeadlineBottomSheet ?? false) {
          matchDeadLineBottomSheet(context);
        }
      }
    });
  }

  int calculateRemainingSeconds(int matchStartTimestamp) {
    DateTime gmtDateTime =
        DateTime.fromMillisecondsSinceEpoch(matchStartTimestamp, isUtc: true);
    DateTime istDateTime =
        gmtDateTime.add(const Duration(hours: 5, minutes: 30));
    DateTime currentTime =
        DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30));
    return istDateTime.difference(currentTime).inSeconds;
  }

  String calculateTimeUntilMatchStart(int matchStartTimestamp) {
    DateTime gmtDateTime =
        DateTime.fromMillisecondsSinceEpoch(matchStartTimestamp, isUtc: true);
    DateTime istDateTime =
        gmtDateTime.add(const Duration(hours: 5, minutes: 30));
    DateTime currentTime =
        DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30));

    Duration difference = istDateTime.difference(currentTime);
    int hours = difference.inHours;
    int minutes = difference.inMinutes.remainder(60);
    int seconds = difference.inSeconds.remainder(60);
    if (difference.isNegative || (hours == 0 && minutes == 0 && seconds == 0)) {
      return '0m 0s';
    } else if (hours == 0 && minutes == 0) {
      return '${minutes}m ${seconds}s'; // Show seconds when less than 1 minute remains
    } else if (hours == 0) {
      return '${minutes}m ${seconds}s'; // Show minutes and seconds when less than 1 hour remains
    } else if (difference.inHours > 48 || difference.inHours > 36) {
      return DateFormat('d MMM')
          .format(istDateTime); // Show date if more than 48 hours remains
    } else if (difference.inHours > 12) {
      return 'Tomorrow'; // Show 'Tomorrow' if between 12 and 48 hours remains
    } else {
      return '${hours}h ${minutes}m'; // Show hours and minutes when between 1 and 12 hours remains
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      calculateTimeUntilMatchStart(int.tryParse(widget.startDate) ?? 0),
      style: widget.textStyle,
    );
  }

  @override
  void dispose() {
    super.dispose();
    timer!.cancel();
  }
}
