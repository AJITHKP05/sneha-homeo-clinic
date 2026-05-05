import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class ClinicLogo extends StatelessWidget {
  const ClinicLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        'assets/images/logo.png',
        width: 50,
        height: 50,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Fallback if the user hasn't saved the image to the assets folder yet
          return Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.local_hospital, color: AppTheme.secondaryGold, size: 48),
              Icon(Icons.eco, color: AppTheme.primaryBlue, size: 24),
            ],
          );
        },
      ),
    );
  }
}
class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Header(),
          Expanded(
            child: SingleChildScrollView(
              key: ValueKey(GoRouterState.of(context).uri.toString()),
              child: Column(
                children: [
                  child,
                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const ClinicLogo(),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Dr. SNEHA'S", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.primaryBlue)),
                  Text("HOMOEOPATHY MULTISPECIALITY CLINIC", style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 1.5, color: AppTheme.textDark, fontSize: 10)),
                ],
              ),
            ],
          ),
          if (MediaQuery.of(context).size.width > 800)
            Row(
              children: [
                _NavBarItem(title: "Home", route: "/"),
                _NavBarItem(title: "About", route: "/about"),
                _NavBarItem(title: "Services", route: "/services"),
                _NavBarItem(title: "Contact", route: "/contact"),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => context.go('/contact'),
                  child: const Text("Book Appointment"),
                ),
              ],
            )
          else
            IconButton(icon: const Icon(Icons.menu), onPressed: () {}), // Mobile menu could be a drawer
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final String title;
  final String route;

  const _NavBarItem({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.toString();
    final isActive = currentRoute == route;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: () => context.go(route),
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? AppTheme.primaryBlue : AppTheme.textDark,
          ),
        ),
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      color: AppTheme.primaryBlue,
      child: Center(
        child: Text(
          "© 2026 ${AppData.clinicName}. All Rights Reserved.",
          style: const TextStyle(color: Colors.white70),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
