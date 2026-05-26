import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/view/location_permission_screen.dart';
import '../../features/auth/view/login_screen.dart';
import '../../features/auth/view/otp_screen.dart';
import '../../features/auth/view/profile_setup_screen.dart';
import '../../features/home/view/home_dashboard_screen.dart';
import 'colors.dart';

class AppRoutes {
  const AppRoutes._();

  static const login = '/login';
  static const otp = '/otp';
  static const home = '/home';
  static const profileSetup = '/profile-setup';
  static const locationPermission = '/location-permission';
  static const notifications = '/notifications';
  static const profile = '/profile';
  static const nearbyMatches = '/nearby-matches';
  static const turfList = '/turf-list';
  static const matchDetails = '/match-details';
}

GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.otp,
      builder: (context, state) => const OtpScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeDashboardScreen(),
    ),
    GoRoute(
      path: AppRoutes.profileSetup,
      builder: (context, state) => const ProfileSetupScreen(),
    ),
    GoRoute(
      path: AppRoutes.locationPermission,
      builder: (context, state) => const LocationPermissionScreen(),
    ),
    GoRoute(
      path: AppRoutes.notifications,
      builder: (context, state) => const _FlowDestinationScreen(
        icon: Icons.notifications_none_rounded,
        title: 'Notifications',
        subtitle: 'Match invites and updates will appear here.',
      ),
    ),
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => const _FlowDestinationScreen(
        icon: Icons.person_rounded,
        title: 'Profile',
        subtitle: 'Player stats, teams, and account details.',
      ),
    ),
    GoRoute(
      path: AppRoutes.nearbyMatches,
      builder: (context, state) => const _FlowDestinationScreen(
        icon: Icons.sports_cricket_rounded,
        title: 'Nearby Matches',
        subtitle: 'Solo player match list opens from here.',
      ),
    ),
    GoRoute(
      path: AppRoutes.turfList,
      builder: (context, state) => const _FlowDestinationScreen(
        icon: Icons.stadium_rounded,
        title: 'Turf List',
        subtitle: 'Choose a turf to create a match or find an opponent.',
      ),
    ),
    GoRoute(
      path: AppRoutes.matchDetails,
      builder: (context, state) => const _FlowDestinationScreen(
        icon: Icons.scoreboard_rounded,
        title: 'Match Details',
        subtitle: 'Review match timing, players, and join details.',
      ),
    ),
  ],
);

class _FlowDestinationScreen extends StatelessWidget {
  const _FlowDestinationScreen({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEAFBF1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 34),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
