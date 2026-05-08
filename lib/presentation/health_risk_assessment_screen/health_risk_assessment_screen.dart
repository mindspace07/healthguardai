
import '../../core/app_export.dart';
import './widgets/assessment_step_indicator_widget.dart';
import './widgets/body_area_selector_widget.dart';
import './widgets/risk_result_widget.dart';
import './widgets/severity_slider_widget.dart';
import './widgets/symptom_selector_widget.dart';

enum AssessmentStep { bodyArea, symptoms, severity, analyzing, results }

class HealthRiskAssessmentScreen extends StatefulWidget {
  const HealthRiskAssessmentScreen({super.key});

  @override
  State<HealthRiskAssessmentScreen> createState() =>
      _HealthRiskAssessmentScreenState();
}

class _HealthRiskAssessmentScreenState extends State<HealthRiskAssessmentScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod for production
  AssessmentStep _currentStep = AssessmentStep.bodyArea;
  String? _selectedBodyArea;
  final List<String> _selectedSymptoms = [];
  double _severityLevel = 3.0;
  late AnimationController _stepTransitionController;
  late Animation<double> _stepFadeAnimation;

  @override
  void initState() {
    super.initState();
    _stepTransitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..forward();
    _stepFadeAnimation = CurvedAnimation(
      parent: _stepTransitionController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _stepTransitionController.dispose();
    super.dispose();
  }

  void _goToStep(AssessmentStep step) {
    _stepTransitionController.reverse().then((_) {
      if (mounted) {
        setState(() => _currentStep = step);
        _stepTransitionController.forward();
      }
    });
  }

  void _startAnalysis() {
    _goToStep(AssessmentStep.analyzing);
    // TODO: Replace with real AI API call
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _goToStep(AssessmentStep.results);
    });
  }

  int get _stepIndex {
    switch (_currentStep) {
      case AssessmentStep.bodyArea:
        return 0;
      case AssessmentStep.symptoms:
        return 1;
      case AssessmentStep.severity:
        return 2;
      case AssessmentStep.analyzing:
      case AssessmentStep.results:
        return 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            if (_currentStep != AssessmentStep.analyzing &&
                _currentStep != AssessmentStep.results)
              AssessmentStepIndicatorWidget(currentStep: _stepIndex),
            Expanded(
              child: FadeTransition(
                opacity: _stepFadeAnimation,
                child: isTablet && _currentStep == AssessmentStep.results
                    ? _buildTabletResultsLayout()
                    : _buildCurrentStep(),
              ),
            ),
            if (_currentStep != AssessmentStep.analyzing &&
                _currentStep != AssessmentStep.results)
              _buildBottomActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (_currentStep == AssessmentStep.bodyArea) {
                Navigator.pop(context);
              } else {
                final steps = AssessmentStep.values;
                final idx = steps.indexOf(_currentStep);
                if (idx > 0) _goToStep(steps[idx - 1]);
              }
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariantDark,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF3A3F5C), width: 1),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: AppTheme.textPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Health Risk Assessment',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  _getStepSubtitle(),
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'AI Powered',
              style: TextStyle(
                color: AppTheme.primary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getStepSubtitle() {
    switch (_currentStep) {
      case AssessmentStep.bodyArea:
        return 'Select affected body area';
      case AssessmentStep.symptoms:
        return 'Choose your symptoms';
      case AssessmentStep.severity:
        return 'Rate symptom severity';
      case AssessmentStep.analyzing:
        return 'AI is analyzing your symptoms';
      case AssessmentStep.results:
        return 'Assessment complete';
    }
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case AssessmentStep.bodyArea:
        return BodyAreaSelectorWidget(
          selectedArea: _selectedBodyArea,
          onAreaSelected: (area) => setState(() => _selectedBodyArea = area),
        );
      case AssessmentStep.symptoms:
        return SymptomSelectorWidget(
          bodyArea: _selectedBodyArea ?? 'General',
          selectedSymptoms: _selectedSymptoms,
          onSymptomsChanged: (symptoms) => setState(() {
            _selectedSymptoms.clear();
            _selectedSymptoms.addAll(symptoms);
          }),
        );
      case AssessmentStep.severity:
        return SeveritySliderWidget(
          severity: _severityLevel,
          symptoms: _selectedSymptoms,
          onSeverityChanged: (val) => setState(() => _severityLevel = val),
        );
      case AssessmentStep.analyzing:
        return _buildAnalyzingState();
      case AssessmentStep.results:
        return RiskResultWidget(
          bodyArea: _selectedBodyArea ?? 'General',
          symptoms: _selectedSymptoms,
          severity: _severityLevel,
          onConsultDoctor: () =>
              Navigator.pushNamed(context, '/ai-doctor-consultation-screen'),
          onReassess: () => _goToStep(AssessmentStep.bodyArea),
        );
    }
  }

  Widget _buildTabletResultsLayout() {
    return Row(children: [Expanded(child: _buildCurrentStep())]);
  }

  Widget _buildAnalyzingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _PulsingAnalysisIcon(),
          const SizedBox(height: 32),
          const Text(
            'Analyzing Your Symptoms',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Our AI is cross-referencing your symptoms\nwith medical databases...',
            style: TextStyle(
              color: AppTheme.textMuted,
              fontSize: 14,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: 200,
            child: LinearProgressIndicator(
              backgroundColor: AppTheme.surfaceVariantDark,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Processing ${0} symptoms · Body area analysis · Risk scoring',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    final canProceed = _currentStep == AssessmentStep.bodyArea
        ? _selectedBodyArea != null
        : _currentStep == AssessmentStep.symptoms
        ? _selectedSymptoms.isNotEmpty
        : true;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: AppTheme.backgroundDark,
        border: const Border(
          top: BorderSide(color: Color(0xFF2A2F45), width: 1),
        ),
      ),
      child: Row(
        children: [
          if (_currentStep != AssessmentStep.bodyArea) ...[
            Expanded(
              child: GestureDetector(
                onTap: () {
                  final steps = AssessmentStep.values
                      .where(
                        (s) =>
                            s != AssessmentStep.analyzing &&
                            s != AssessmentStep.results,
                      )
                      .toList();
                  final idx = steps.indexOf(_currentStep);
                  if (idx > 0) _goToStep(steps[idx - 1]);
                },
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceVariantDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF3A3F5C),
                      width: 1,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Back',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: canProceed
                  ? () {
                      if (_currentStep == AssessmentStep.severity) {
                        _startAnalysis();
                      } else {
                        final steps = [
                          AssessmentStep.bodyArea,
                          AssessmentStep.symptoms,
                          AssessmentStep.severity,
                        ];
                        final idx = steps.indexOf(_currentStep);
                        if (idx < steps.length - 1) {
                          _goToStep(steps[idx + 1]);
                        }
                      }
                    }
                  : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 52,
                decoration: BoxDecoration(
                  gradient: canProceed ? AppTheme.primaryGradient : null,
                  color: canProceed ? null : AppTheme.surfaceVariantDark,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: canProceed ? [AppTheme.glowShadow] : null,
                ),
                child: Center(
                  child: Text(
                    _currentStep == AssessmentStep.severity
                        ? 'Analyze Now'
                        : 'Continue',
                    style: TextStyle(
                      color: canProceed ? Colors.white : AppTheme.textMuted,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsingAnalysisIcon extends StatefulWidget {
  @override
  State<_PulsingAnalysisIcon> createState() => _PulsingAnalysisIconState();
}

class _PulsingAnalysisIconState extends State<_PulsingAnalysisIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Transform.scale(
              scale: _animation.value * 1.4,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.primary.withAlpha(
                    (30 * _animation.value).toInt(),
                  ),
                ),
              ),
            ),
            Transform.scale(
              scale: _animation.value * 1.2,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.primary.withAlpha(
                    (50 * _animation.value).toInt(),
                  ),
                ),
              ),
            ),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppTheme.primaryGradient,
                boxShadow: [AppTheme.glowShadow],
              ),
              child: const Icon(
                Icons.biotech_rounded,
                color: Colors.white,
                size: 44,
              ),
            ),
          ],
        );
      },
    );
  }
}
