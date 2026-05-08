

import '../../../core/app_export.dart';

class _Condition {
  final String name;
  final int matchPercent;
  final String description;

  const _Condition({
    required this.name,
    required this.matchPercent,
    required this.description,
  });
}

class RiskResultWidget extends StatefulWidget {
  final String bodyArea;
  final List<String> symptoms;
  final double severity;
  final VoidCallback onConsultDoctor;
  final VoidCallback onReassess;

  const RiskResultWidget({
    super.key,
    required this.bodyArea,
    required this.symptoms,
    required this.severity,
    required this.onConsultDoctor,
    required this.onReassess,
  });

  @override
  State<RiskResultWidget> createState() => _RiskResultWidgetState();
}

class _RiskResultWidgetState extends State<RiskResultWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scoreAnimation;

  HealthStatus get _riskStatus {
    if (widget.severity <= 2) return HealthStatus.low;
    if (widget.severity <= 3.5) return HealthStatus.medium;
    return HealthStatus.high;
  }

  Color get _riskColor {
    switch (_riskStatus) {
      case HealthStatus.low:
        return AppTheme.success;
      case HealthStatus.medium:
        return AppTheme.warning;
      default:
        return AppTheme.errorColor;
    }
  }

  String get _riskTitle {
    switch (_riskStatus) {
      case HealthStatus.low:
        return 'Low Risk';
      case HealthStatus.medium:
        return 'Medium Risk';
      default:
        return 'High Risk';
    }
  }

  String get _riskAdvice {
    switch (_riskStatus) {
      case HealthStatus.low:
        return 'Your symptoms suggest a mild condition. Rest, hydrate, and monitor for changes. Consult a doctor if symptoms persist beyond 48 hours.';
      case HealthStatus.medium:
        return 'Your symptoms require attention. Consider scheduling a consultation with a doctor within the next 24 hours to assess your condition.';
      default:
        return 'Your symptoms indicate a potentially serious condition. We strongly recommend seeking medical care immediately or consulting our AI doctor now.';
    }
  }

  List<_Condition> get _conditions {
    final areaConditions = <String, List<_Condition>>{
      'head': [
        _Condition(
          name: 'Tension Headache',
          matchPercent: 78,
          description: 'Most common type, often related to stress',
        ),
        _Condition(
          name: 'Migraine',
          matchPercent: 54,
          description: 'Recurring headaches with varying intensity',
        ),
        _Condition(
          name: 'Cervicogenic Headache',
          matchPercent: 31,
          description: 'Headache originating from neck issues',
        ),
      ],
      'chest': [
        _Condition(
          name: 'Musculoskeletal Pain',
          matchPercent: 65,
          description: 'Chest wall muscle strain or inflammation',
        ),
        _Condition(
          name: 'GERD / Acid Reflux',
          matchPercent: 48,
          description: 'Stomach acid causing chest discomfort',
        ),
        _Condition(
          name: 'Anxiety-related',
          matchPercent: 40,
          description: 'Stress and anxiety causing chest tightness',
        ),
      ],
      'skin': [
        _Condition(
          name: 'Contact Dermatitis',
          matchPercent: 72,
          description: 'Skin reaction to allergen or irritant',
        ),
        _Condition(
          name: 'Eczema',
          matchPercent: 58,
          description: 'Chronic inflammatory skin condition',
        ),
        _Condition(
          name: 'Psoriasis',
          matchPercent: 34,
          description: 'Autoimmune skin disorder',
        ),
      ],
    };
    return areaConditions[widget.bodyArea] ??
        [
          _Condition(
            name: 'Viral Infection',
            matchPercent: 62,
            description: 'Common viral illness with systemic symptoms',
          ),
          _Condition(
            name: 'Stress & Fatigue',
            matchPercent: 55,
            description: 'Physical and mental exhaustion',
          ),
          _Condition(
            name: 'Nutritional Deficiency',
            matchPercent: 38,
            description: 'Lack of essential vitamins or minerals',
          ),
        ];
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _scoreAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRiskHeader(),
          const SizedBox(height: 20),
          _buildAdviceCard(),
          const SizedBox(height: 20),
          const Text(
            'Possible Conditions',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'AI-identified based on your symptoms — not a diagnosis',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 11),
          ),
          const SizedBox(height: 12),
          ..._conditions.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _ConditionCard(condition: c, riskColor: _riskColor),
            ),
          ),
          const SizedBox(height: 20),
          _buildActionButtons(),
          const SizedBox(height: 12),
          _buildDisclaimerCard(),
        ],
      ),
    );
  }

  Widget _buildRiskHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: _riskColor.withAlpha(15),
        border: Border.all(color: _riskColor.withAlpha(80), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: _riskColor.withAlpha(30),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusBadgeWidget(status: _riskStatus),
                const SizedBox(height: 10),
                Text(
                  _riskTitle,
                  style: TextStyle(
                    color: _riskColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.symptoms.length} symptoms · ${widget.bodyArea.capitalize()} area',
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _scoreAnimation,
            builder: (_, __) {
              final score =
                  (_scoreAnimation.value * (100 - (widget.severity - 1) * 18))
                      .toInt();
              return Column(
                children: [
                  Text(
                    '$score',
                    style: TextStyle(
                      color: _riskColor,
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Risk Score',
                    style: TextStyle(
                      color: _riskColor.withAlpha(180),
                      fontSize: 11,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAdviceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2F45), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Center(
              child: CustomIconWidget(
                iconName: 'info',
                color: AppTheme.primary,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _riskAdvice,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        GestureDetector(
          onTap: widget.onConsultDoctor,
          child: Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [AppTheme.glowShadow],
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: 'video_call',
                  color: Colors.white,
                  size: 20,
                ),
                SizedBox(width: 8),
                Text(
                  'Consult AI Doctor Now',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: widget.onReassess,
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.surfaceVariantDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF3A3F5C), width: 1),
            ),
            child: const Center(
              child: Text(
                'Start New Assessment',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDisclaimerCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.warningContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.warning.withAlpha(60), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomIconWidget(
            iconName: 'warning',
            color: AppTheme.warning,
            size: 16,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'This assessment is for informational purposes only and does not constitute medical advice. Always consult a qualified healthcare professional for diagnosis and treatment.',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 11,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConditionCard extends StatelessWidget {
  final _Condition condition;
  final Color riskColor;

  const _ConditionCard({required this.condition, required this.riskColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2F45), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  condition.name,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  condition.description,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${condition.matchPercent}%',
                style: TextStyle(
                  color: riskColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'match',
                style: TextStyle(color: AppTheme.textMuted, fontSize: 10),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: 60,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: condition.matchPercent / 100,
                    backgroundColor: AppTheme.surfaceVariantDark,
                    valueColor: AlwaysStoppedAnimation<Color>(riskColor),
                    minHeight: 4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
