import 'dart:ui';


import '../../../core/app_export.dart';

class _FeatureItem {
  final String id;
  final String title;
  final String subtitle;
  final String iconName;
  final List<Color> gradientColors;

  const _FeatureItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconName,
    required this.gradientColors,
  });
}

class FeatureGridWidget extends StatefulWidget {
  final Function(String) onFeatureTap;
  final bool tabletMode;

  const FeatureGridWidget({
    super.key,
    required this.onFeatureTap,
    this.tabletMode = false,
  });

  @override
  State<FeatureGridWidget> createState() => _FeatureGridWidgetState();
}

class _FeatureGridWidgetState extends State<FeatureGridWidget>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod for production
  late AnimationController _staggerController;
  final List<Animation<double>> _itemAnimations = [];

  static const List<_FeatureItem> _features = [
    _FeatureItem(
      id: 'ai_assessment',
      title: 'AI Risk Check',
      subtitle: 'Symptom analysis',
      iconName: 'health_and_safety',
      gradientColors: [Color(0xFF4A90D9), Color(0xFF5B6CF0)],
    ),
    _FeatureItem(
      id: 'camera_scan',
      title: 'Camera Scan',
      subtitle: 'Skin, eye, throat',
      iconName: 'camera_alt',
      gradientColors: [Color(0xFF2ECC8A), Color(0xFF1AA870)],
    ),
    _FeatureItem(
      id: 'doctor_chat',
      title: 'AI Doctor',
      subtitle: 'Voice & video chat',
      iconName: 'video_call',
      gradientColors: [Color(0xFF5B6CF0), Color(0xFF9B59B6)],
    ),
    _FeatureItem(
      id: 'medications',
      title: 'Medications',
      subtitle: 'Reminders & tracking',
      iconName: 'medication',
      gradientColors: [Color(0xFFF0A500), Color(0xFFD4880A)],
    ),
    _FeatureItem(
      id: 'health_records',
      title: 'Health Records',
      subtitle: 'Medical history',
      iconName: 'description',
      gradientColors: [Color(0xFFE85D5D), Color(0xFFC43A3A)],
    ),
    _FeatureItem(
      id: 'find_nearby',
      title: 'Find Nearby',
      subtitle: 'Doctors & hospitals',
      iconName: 'local_hospital',
      gradientColors: [Color(0xFF00BCD4), Color(0xFF0097A7)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    for (int i = 0; i < _features.length; i++) {
      final start = (i * 0.1).clamp(0.0, 0.6);
      final end = (start + 0.4).clamp(0.0, 1.0);
      _itemAnimations.add(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );
    }
    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = widget.tabletMode ? 3 : 2;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
        ),
        itemCount: _features.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _itemAnimations[index],
            builder: (_, child) {
              return Transform.translate(
                offset: Offset(0, 20 * (1 - _itemAnimations[index].value)),
                child: Opacity(
                  opacity: _itemAnimations[index].value,
                  child: child,
                ),
              );
            },
            child: _FeatureCard(
              feature: _features[index],
              onTap: () => widget.onFeatureTap(_features[index].id),
            ),
          );
        },
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final _FeatureItem feature;
  final VoidCallback onTap;

  const _FeatureCard({required this.feature, required this.onTap});

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _pressController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressController.forward(),
      onTapUp: (_) {
        _pressController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (_, child) {
          return Transform.scale(scale: _scaleAnimation.value, child: child);
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppTheme.surfaceDark,
            border: Border.all(color: const Color(0xFF2A2F45), width: 1),
            boxShadow: [AppTheme.cardShadow],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: widget.feature.gradientColors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: widget.feature.gradientColors.first
                                .withAlpha(80),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: CustomIconWidget(
                          iconName: widget.feature.iconName,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      widget.feature.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.feature.subtitle,
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
