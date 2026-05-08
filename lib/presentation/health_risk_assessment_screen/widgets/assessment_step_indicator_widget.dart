
import '../../../core/app_export.dart';

class AssessmentStepIndicatorWidget extends StatelessWidget {
  final int currentStep;

  const AssessmentStepIndicatorWidget({super.key, required this.currentStep});

  static const List<String> _stepLabels = [
    'Body Area',
    'Symptoms',
    'Severity',
    'Results',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Row(
        children: List.generate(_stepLabels.length * 2 - 1, (index) {
          if (index.isOdd) {
            final stepIndex = index ~/ 2;
            final isCompleted = stepIndex < currentStep;
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 2,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppTheme.primary
                      : const Color(0xFF2A2F45),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            );
          }
          final stepIndex = index ~/ 2;
          final isActive = stepIndex == currentStep;
          final isCompleted = stepIndex < currentStep;

          return Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isActive ? 32 : 24,
                height: isActive ? 32 : 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isActive || isCompleted
                      ? AppTheme.primaryGradient
                      : null,
                  color: isActive || isCompleted
                      ? null
                      : AppTheme.surfaceVariantDark,
                  border: Border.all(
                    color: isActive || isCompleted
                        ? Colors.transparent
                        : const Color(0xFF3A3F5C),
                    width: 1.5,
                  ),
                  boxShadow: isActive ? [AppTheme.glowShadow] : null,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 13,
                        )
                      : Text(
                          '${stepIndex + 1}',
                          style: TextStyle(
                            color: isActive ? Colors.white : AppTheme.textMuted,
                            fontSize: isActive ? 13 : 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _stepLabels[stepIndex],
                style: TextStyle(
                  color: isActive ? AppTheme.primary : AppTheme.textMuted,
                  fontSize: 9,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
