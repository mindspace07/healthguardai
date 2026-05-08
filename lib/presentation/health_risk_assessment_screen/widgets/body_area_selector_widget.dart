import 'dart:ui';


import '../../../core/app_export.dart';

class _BodyArea {
  final String id;
  final String label;
  final String iconName;
  final Color color;

  const _BodyArea({
    required this.id,
    required this.label,
    required this.iconName,
    required this.color,
  });
}

class BodyAreaSelectorWidget extends StatelessWidget {
  final String? selectedArea;
  final Function(String) onAreaSelected;

  const BodyAreaSelectorWidget({
    super.key,
    required this.selectedArea,
    required this.onAreaSelected,
  });

  static const List<_BodyArea> _areas = [
    _BodyArea(
      id: 'head',
      label: 'Head & Brain',
      iconName: 'psychology',
      color: Color(0xFF4A90D9),
    ),
    _BodyArea(
      id: 'chest',
      label: 'Chest & Heart',
      iconName: 'monitor_heart',
      color: Color(0xFFE85D5D),
    ),
    _BodyArea(
      id: 'abdomen',
      label: 'Abdomen',
      iconName: 'healing',
      color: Color(0xFFF0A500),
    ),
    _BodyArea(
      id: 'skin',
      label: 'Skin & Hair',
      iconName: 'biotech',
      color: Color(0xFF2ECC8A),
    ),
    _BodyArea(
      id: 'eyes',
      label: 'Eyes & Vision',
      iconName: 'visibility',
      color: Color(0xFF5B6CF0),
    ),
    _BodyArea(
      id: 'throat',
      label: 'Throat & Neck',
      iconName: 'record_voice_over',
      color: Color(0xFF00BCD4),
    ),
    _BodyArea(
      id: 'joints',
      label: 'Joints & Bones',
      iconName: 'body_scan',
      color: Color(0xFF9B59B6),
    ),
    _BodyArea(
      id: 'general',
      label: 'General / Whole Body',
      iconName: 'health_and_safety',
      color: Color(0xFF4A90D9),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Where are you experiencing symptoms?',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Select the primary area of concern for more accurate analysis.',
            style: TextStyle(
              color: AppTheme.textMuted,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
            ),
            itemCount: _areas.length,
            itemBuilder: (context, index) {
              final area = _areas[index];
              final isSelected = selectedArea == area.id;
              return GestureDetector(
                onTap: () => onAreaSelected(area.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: isSelected
                        ? area.color.withAlpha(30)
                        : AppTheme.surfaceDark,
                    border: Border.all(
                      color: isSelected ? area.color : const Color(0xFF2A2F45),
                      width: isSelected ? 1.5 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: area.color.withAlpha(50),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: area.color.withAlpha(
                                      isSelected ? 50 : 25,
                                    ),
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Center(
                                    child: CustomIconWidget(
                                      iconName: area.iconName,
                                      color: area.color,
                                      size: 18,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: area.color,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              area.label,
                              style: TextStyle(
                                color: isSelected
                                    ? area.color
                                    : AppTheme.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
