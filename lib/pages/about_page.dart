import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildPageHeader(context),
        _buildDoctorProfile(context),
        _buildPhilosophy(context),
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
          child: Text(
            "About Dr. Sneha's Clinic",
            style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorProfile(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80.0, horizontal: 40.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: FadeInLeft(
              child: Container(
                height: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey[200],
                  image: const DecorationImage(
                    image: AssetImage('assets/images/hero.png'), // Reusing hero image for now
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 60),
          Expanded(
            flex: 3,
            child: FadeInRight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("MEET YOUR DOCTOR", style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppTheme.secondaryGold, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 16),
                  Text(AppData.doctorName, style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppTheme.primaryBlue)),
                  const SizedBox(height: 8),
                  Text("Chief Homoeopathic Physician", style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.textLight)),
                  const SizedBox(height: 24),
                  Text(
                    AppData.aboutDoctorDesc1,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppData.aboutDoctorDesc2,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhilosophy(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppTheme.backgroundLight,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      child: Column(
        children: [
          Text("Our Philosophy", style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppTheme.primaryBlue)),
          const SizedBox(height: 16),
          Container(width: 60, height: 4, color: AppTheme.secondaryGold),
          const SizedBox(height: 40),
          FadeInUp(
            child: Wrap(
              spacing: 40,
              runSpacing: 40,
              alignment: WrapAlignment.center,
              children: [
                _buildPhilosophyCard(context, Icons.nature_people, "Natural Healing", "Stimulating the body's own healing mechanisms using natural medicine."),
                _buildPhilosophyCard(context, Icons.person, "Individualized Care", "Every patient is unique, and so are our treatment protocols."),
                _buildPhilosophyCard(context, Icons.shield, "Safe & Effective", "No side effects. Safe for infants, pregnant women, and the elderly."),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhilosophyCard(BuildContext context, IconData icon, String title, String description) {
    return SizedBox(
      width: 320,
      height: 260,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          children: [
            Icon(icon, size: 60, color: AppTheme.secondaryGold),
            const SizedBox(height: 24),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Text(description, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
