
import 'package:flutter/material.dart';

import '../../core/widgets/section_heading.dart';
import '../../data/mock/mock_data.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        const SectionHeading(
          title: 'Activity',
          subtitle: 'A pulse on the conversations around you.',
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.tertiary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 18,
                color: Color(0xFF3DAE9A),
              ),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Sample activity · These are illustrative notifications, '
                  'not live account events.',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        for (final item in sampleActivities)
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),
              leading: Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: colors.primary.withValues(alpha: 0.1),
                    child: Icon(
                      IconData(
                        item.iconCode,
                        fontFamily: 'MaterialIcons',
                      ),
                      color: colors.primary,
                    ),
                  ),
                  if (item.unread)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: colors.tertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(item.detail),
              ),
              trailing: Text(
                item.time,
                style: TextStyle(
                  fontSize: 10,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
