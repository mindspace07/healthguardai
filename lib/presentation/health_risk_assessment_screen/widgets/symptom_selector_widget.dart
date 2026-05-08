
import '../../../core/app_export.dart';

class SymptomSelectorWidget extends StatelessWidget {
  final String bodyArea;
  final List<String> selectedSymptoms;
  final Function(List<String>) onSymptomsChanged;

  const SymptomSelectorWidget({
    super.key,
    required this.bodyArea,
    required this.selectedSymptoms,
    required this.onSymptomsChanged,
  });

  static const Map<String, List<String>> _symptomsByArea = {
    'head': [
      'Headache',
      'Migraine',
      'Dizziness',
      'Memory issues',
      'Confusion',
      'Vision blurred',
      'Ear ringing',
      'Facial pain',
      'Scalp tenderness',
      'Neck stiffness',
    ],
    'chest': [
      'Chest pain',
      'Shortness of breath',
      'Palpitations',
      'Rapid heartbeat',
      'Chest tightness',
      'Cough',
      'Wheezing',
      'Pain on breathing',
    ],
    'abdomen': [
      'Stomach pain',
      'Nausea',
      'Vomiting',
      'Bloating',
      'Diarrhea',
      'Constipation',
      'Loss of appetite',
      'Acid reflux',
    ],
    'skin': [
      'Rash',
      'Itching',
      'Redness',
      'Dry patches',
      'Blistering',
      'Discoloration',
      'Swelling',
      'Peeling skin',
    ],
    'eyes': [
      'Blurry vision',
      'Eye pain',
      'Redness',
      'Discharge',
      'Light sensitivity',
      'Double vision',
      'Dry eyes',
      'Swollen eyelid',
    ],
    'throat': [
      'Sore throat',
      'Difficulty swallowing',
      'Hoarseness',
      'Neck lump',
      'Swollen glands',
      'Dry throat',
      'Bad breath',
    ],
    'joints': [
      'Joint pain',
      'Swelling',
      'Stiffness',
      'Limited movement',
      'Muscle weakness',
      'Bone pain',
      'Tenderness',
      'Cracking sounds',
    ],
    'general': [
      'Fatigue',
      'Fever',
      'Chills',
      'Weight loss',
      'Night sweats',
      'Loss of appetite',
      'Weakness',
      'Malaise',
      'Anxiety',
      'Sleep issues',
    ],
  };

  List<String> get _symptoms =>
      _symptomsByArea[bodyArea] ?? _symptomsByArea['general']!;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select your symptoms',
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${selectedSymptoms.length} selected · Select all that apply',
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _symptoms.map((symptom) {
              final isSelected = selectedSymptoms.contains(symptom);
              return GestureDetector(
                onTap: () {
                  final updated = List<String>.from(selectedSymptoms);
                  if (isSelected) {
                    updated.remove(symptom);
                  } else {
                    updated.add(symptom);
                  }
                  onSymptomsChanged(updated);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.primaryContainer
                        : AppTheme.surfaceVariantDark,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.primary
                          : const Color(0xFF3A3F5C),
                      width: isSelected ? 1.5 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppTheme.primary.withAlpha(40),
                              blurRadius: 8,
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isSelected) ...[
                        const Icon(
                          Icons.check_rounded,
                          color: AppTheme.primary,
                          size: 13,
                        ),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        symptom,
                        style: TextStyle(
                          color: isSelected
                              ? AppTheme.primary
                              : AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          if (selectedSymptoms.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer.withAlpha(80),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppTheme.primary.withAlpha(50),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const CustomIconWidget(
                    iconName: 'info',
                    color: AppTheme.primary,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${selectedSymptoms.length} symptom${selectedSymptoms.length > 1 ? 's' : ''} selected. The more symptoms you add, the more accurate the AI analysis.',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
