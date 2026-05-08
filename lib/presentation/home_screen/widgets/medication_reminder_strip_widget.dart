import 'dart:ui';


import '../../../core/app_export.dart';

class _MedicationItem {
  final String name;
  final String dosage;
  final String time;
  final String iconName;
  final Color color;
  final bool taken;

  const _MedicationItem({
    required this.name,
    required this.dosage,
    required this.time,
    required this.iconName,
    required this.color,
    required this.taken,
  });
}

class MedicationReminderStripWidget extends StatefulWidget {
  const MedicationReminderStripWidget({super.key});

  @override
  State<MedicationReminderStripWidget> createState() =>
      _MedicationReminderStripWidgetState();
}

class _MedicationReminderStripWidgetState
    extends State<MedicationReminderStripWidget> {
  // TODO: Replace with Riverpod for production
  final List<_MedicationItem> _medications = const [
    _MedicationItem(
      name: 'Metformin',
      dosage: '500mg',
      time: '8:00 AM',
      iconName: 'medication',
      color: Color(0xFF4A90D9),
      taken: true,
    ),
    _MedicationItem(
      name: 'Lisinopril',
      dosage: '10mg',
      time: '2:00 PM',
      iconName: 'local_pharmacy',
      color: Color(0xFFF0A500),
      taken: false,
    ),
    _MedicationItem(
      name: 'Atorvastatin',
      dosage: '20mg',
      time: '9:00 PM',
      iconName: 'healing',
      color: Color(0xFF5B6CF0),
      taken: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _medications.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final med = _medications[index];
          return _MedicationCard(
            medication: med,
            onMarkTaken: () {
              // TODO: Replace with Riverpod state update
            },
          );
        },
      ),
    );
  }
}

class _MedicationCard extends StatelessWidget {
  final _MedicationItem medication;
  final VoidCallback onMarkTaken;

  const _MedicationCard({required this.medication, required this.onMarkTaken});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppTheme.surfaceDark,
        border: Border.all(
          color: medication.taken
              ? AppTheme.success.withAlpha(60)
              : const Color(0xFF2A2F45),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: medication.color.withAlpha(30),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: medication.color.withAlpha(60),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: CustomIconWidget(
                          iconName: medication.iconName,
                          color: medication.color,
                          size: 16,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: medication.taken
                            ? AppTheme.success
                            : AppTheme.surfaceVariantDark,
                        shape: BoxShape.circle,
                      ),
                      child: medication.taken
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 13,
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  medication.name,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${medication.dosage} · ${medication.time}',
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
