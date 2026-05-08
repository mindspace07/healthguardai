
import '../../core/app_export.dart';
import '../../routes/app_routes.dart';
import './widgets/feature_grid_widget.dart';
import './widgets/health_summary_card_widget.dart';
import './widgets/home_app_bar_widget.dart';
import './widgets/medication_reminder_strip_widget.dart';
import './widgets/recent_activity_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod for production
  late AnimationController _entranceController;
  late Animation<double> _fadeAnimation;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _loadData();
  }

  Future<void> _loadData() async {
    // TODO: Replace with real API call
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() => _isLoading = false);
      _entranceController.forward();
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: _isLoading
            ? const SkeletonHomeScreen()
            : FadeTransition(
                opacity: _fadeAnimation,
                child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
              ),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeAppBarWidget(),
              const SizedBox(height: 20),
              const HealthSummaryCardWidget(),
              const SizedBox(height: 24),
              _buildSectionHeader('Features', null),
              const SizedBox(height: 12),
              FeatureGridWidget(onFeatureTap: _handleFeatureTap),
              const SizedBox(height: 24),
              _buildSectionHeader('Medication Reminders', 'See All'),
              const SizedBox(height: 12),
              const MedicationReminderStripWidget(),
              const SizedBox(height: 24),
              _buildSectionHeader('Recent Activity', 'View All'),
              const SizedBox(height: 12),
              const RecentActivityWidget(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeAppBarWidget(),
                    const SizedBox(height: 20),
                    _buildSectionHeader('Features', null),
                    const SizedBox(height: 12),
                    FeatureGridWidget(
                      onFeatureTap: _handleFeatureTap,
                      tabletMode: true,
                    ),
                    const SizedBox(height: 24),
                    _buildSectionHeader('Medication Reminders', 'See All'),
                    const SizedBox(height: 12),
                    const MedicationReminderStripWidget(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 1,
          color: const Color(0xFF2A2F45),
          margin: const EdgeInsets.symmetric(vertical: 16),
        ),
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const HealthSummaryCardWidget(),
                const SizedBox(height: 20),
                _buildSectionHeader('Recent Activity', 'View All'),
                const SizedBox(height: 12),
                const RecentActivityWidget(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String? actionLabel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (actionLabel != null)
            GestureDetector(
              onTap: () {},
              child: Text(
                actionLabel,
                style: const TextStyle(
                  color: AppTheme.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _handleFeatureTap(String featureId) {
    switch (featureId) {
      case 'ai_assessment':
        Navigator.pushNamed(context, AppRoutes.healthRiskAssessmentScreen);
        break;
      case 'doctor_chat':
        Navigator.pushNamed(context, AppRoutes.aiDoctorConsultationScreen);
        break;
      case 'camera_scan':
        Navigator.pushNamed(context, AppRoutes.healthRiskAssessmentScreen);
        break;
      default:
        _showComingSoon(featureId);
    }
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon'),
        backgroundColor: AppTheme.surfaceVariantDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
