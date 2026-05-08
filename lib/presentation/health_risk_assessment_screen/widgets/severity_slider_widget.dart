
import '../../../core/app_export.dart';

class SeveritySliderWidget extends StatelessWidget {
  final double severity;
  final List<String> symptoms;
  final Function(double) onSeverityChanged;

  const SeveritySliderWidget({
    super.key,
    required this.severity,
    required this.symptoms,
    required this.onSeverityChanged,
  });

  Color get _severityColor {
    if (severity <= 2) return AppTheme.success;
    if (severity <= 4) return AppTheme.warning;
    return AppTheme.errorColor;
  }

  String get _severityLabel {
    if (severity <= 1) return 'Very Mild';
    if (severity <= 2) return 'Mild';
    if (severity <= 3) return 'Moderate';
    if (severity <= 4) return 'Severe';
    return 'Very Severe';
  }

  String get _severityDescription {
    if (severity <= 2) {
      return 'Symptoms are manageable and not interfering significantly with daily activities.';
    }
    if (severity <= 4) {
      return 'Symptoms are noticeable and affecting some daily activities. Monitor closely.';
    }
    return 'Symptoms are significantly impacting daily life. Consider seeking immediate care.';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How severe are your symptoms?',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Rate the overall severity on a scale of 1 to 5.',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
          ),
          const SizedBox(height: 32),
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _severityColor.withAlpha(20),
                border: Border.all(color: _severityColor, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: _severityColor.withAlpha(50),
                    blurRadius: 24,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    severity.toStringAsFixed(1),
                    style: TextStyle(
                      color: _severityColor,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '/ 5.0',
                    style: TextStyle(
                      color: _severityColor.withAlpha(150),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: _severityColor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              child: Text(_severityLabel),
            ),
          ),
          const SizedBox(height: 20),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: _severityColor,
              thumbColor: _severityColor,
              overlayColor: _severityColor.withAlpha(25),
              trackHeight: 6,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
            ),
            child: Slider(
              value: severity,
              min: 1,
              max: 5,
              divisions: 8,
              onChanged: onSeverityChanged,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '1 – Very Mild',
                  style: TextStyle(color: AppTheme.textMuted, fontSize: 11),
                ),
                const Text(
                  '5 – Very Severe',
                  style: TextStyle(color: AppTheme.textMuted, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _severityColor.withAlpha(15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _severityColor.withAlpha(60), width: 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomIconWidget(
                  iconName: severity > 4 ? 'warning' : 'info',
                  color: _severityColor,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _severityDescription,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (symptoms.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              'Symptoms to analyze:',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: symptoms
                  .map(
                    (s) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceVariantDark,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: const Color(0xFF3A3F5C),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        s,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
