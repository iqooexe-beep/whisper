class ActivityItem {
  const ActivityItem({
    required this.title,
    required this.detail,
    required this.time,
    required this.iconCode,
    this.unread = false,
  });
  final String title;
  final String detail;
  final String time;
  final int iconCode;
  final bool unread;
}
