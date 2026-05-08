import 'package:flutter/material.dart';

import '../presentation/ai_doctor_consultation_screen/ai_doctor_consultation_screen.dart';
import '../presentation/health_risk_assessment_screen/health_risk_assessment_screen.dart';
import '../presentation/home_screen/home_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String homeScreen = '/home-screen';
  static const String healthRiskAssessmentScreen =
      '/health-risk-assessment-screen';
  static const String aiDoctorConsultationScreen =
      '/ai-doctor-consultation-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomeScreen(),
    homeScreen: (context) => const HomeScreen(),
    healthRiskAssessmentScreen: (context) => const HealthRiskAssessmentScreen(),
    aiDoctorConsultationScreen: (context) => const AiDoctorConsultationScreen(),
  };
}
