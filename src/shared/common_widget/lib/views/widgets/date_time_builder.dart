import 'package:date_time_converter/utils/date_time_utils.dart';
import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

class DateTimeBuilder extends StatelessWidget {
  const DateTimeBuilder({super.key, this.at, this.dateTime});

  final String? at;
  final DateTime? dateTime;

  @override
  Widget build(BuildContext context) {
    String? time;
    if (dateTime != null) {
      time = TimeUtils.timeAgo(dateTime!);
    } else if (at != null) {
      time = TimeUtils.timeAgo(TimeUtils.stringToDateTime(at!));
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(time ?? "", style: AppTextStyles.caption),
    );
  }
}