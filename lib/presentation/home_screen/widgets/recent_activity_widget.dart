

import '../../../core/app_export.dart';

class _ActivityItem {
  final String title;
  final String subtitle;
  final String time;
  final String iconName;
  final Color iconColor;
  final HealthStatus? status;

  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.iconName,
    required this.iconColor,
    this.status,
  });
}

class RecentActivityWidget extends StatelessWidget {
  const RecentActivityWidget({super.key});

  static const List<_ActivityItem> _activities = [
    _ActivityItem(
      title: 'Health Risk Assessment',
      subtitle: 'Headache, fatigue — 3 symptoms analyzed',
      time: '2h ago',
      iconName: 'health_and_safety',
      iconColor: Color(0xFF4A90D9),
      status: HealthStatus.low,
    ),
    _ActivityItem(
      title: 'Medication Taken',
      subtitle: 'Metformin 500mg — Morning dose',
      time: '5h ago',
      iconName: 'medication',
      iconColor: Color(0xFF2ECC8A),
    ),
    _ActivityItem(
      title: 'AI Doctor Consultation',
      subtitle: 'Dr. Priya Sharma — 18 min session',
      time: 'Yesterday',
      iconName: 'video_call',
      iconColor: Color(0xFF5B6CF0),
      status: HealthStatus.stable,
    ),
    _ActivityItem(
      title: 'Camera Scan — Skin',
      subtitle: 'Left forearm rash analyzed',
      time: '2 days ago',
      iconName: 'camera_alt',
      iconColor: Color(0xFFF0A500),
      status: HealthStatus.medium,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: _activities.asMap().entries.map((entry) {
          final index = entry.key;
          final activity = entry.value;
          return Padding(
            padding: EdgeInsets.only(
              bottom: index < _activities.length - 1 ? 10 : 0,
            ),
            child: _ActivityRow(activity: activity),
          );
        }).toList(),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final _ActivityItem activity;

  const _ActivityRow({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2F45), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: activity.iconColor.withAlpha(25),
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: activity.iconColor.withAlpha(60),
                  width: 1,
                ),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: activity.iconName,
                  color: activity.iconColor,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    activity.subtitle,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  activity.time,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                if (activity.status != null) ...[
                  const SizedBox(height: 4),
                  StatusBadgeWidget(status: activity.status!, compact: true),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
