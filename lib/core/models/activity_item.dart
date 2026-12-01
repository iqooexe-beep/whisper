
import 'package:flutter/material.dart';

class ActivityItem {
  const ActivityItem({
    required this.title,
    required this.detail,
    required this.time,
    required this.icon,
    this.unread = false,
  });

  final String title;
  final String detail;
  final String time;
  final IconData icon;
  final bool unread;
}
