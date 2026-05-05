import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildPageHeader(context),
        _buildServicesGrid(context),
      ],
    );
  }

  Widget _buildPageHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: const BoxDecoration(
        color: AppTheme.primaryBlue,
      ),
      child: Center(
        child: FadeInDown(
          child: Column(
            children: [
              Text(
                "Our Treatments & Services",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                "Comprehensive Homoeopathic care for a better, healthier life.",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.secondaryGold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServicesGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80.0, horizontal: 40.0),
      child: Wrap(
        spacing: 30,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: AppData.servicesList.map((s) {
          return FadeInUp(
            child: _buildServiceCard(
              context,
              _getIconFromString(s["icon"] as String),
              s["title"] as String,
              s["desc"] as String,
            ),
          );
        }).toList(),
      ),
    );
  }

  IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'child_care': return Icons.child_care;
      case 'face': return Icons.face;
      case 'air': return Icons.air;
      case 'pregnant_woman': return Icons.pregnant_woman;
      case 'psychology': return Icons.psychology;
      case 'monitor_heart': return Icons.monitor_heart;
      case 'healing': return Icons.healing;
      case 'accessibility': return Icons.accessibility;
      default: return Icons.medical_services;
    }
  }

  Widget _buildServiceCard(BuildContext context, IconData icon, String title, String description) {
    return SizedBox(
      width: 350,
      height: 320,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppTheme.primaryBlue),
            ),
            const SizedBox(height: 24),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text(description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
          ],
        ),
      ),
    );
  }
}
