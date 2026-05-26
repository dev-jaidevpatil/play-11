import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/const/colors.dart';
import '../../../core/const/router.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  static bool _hasAskedLocation = false;
  bool _isRefreshingNearby = false;

  @override
  void initState() {
    super.initState();

    if (!_hasAskedLocation) {
      _hasAskedLocation = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _showLocationPermissionPopup();
        }
      });
    }
  }

  Future<void> _showLocationPermissionPopup() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.card,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEAFBF1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Allow location access to find nearby players and matches',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text('Skip'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _refreshNearbyMatches();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text('Allow'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _refreshNearbyMatches() async {
    setState(() => _isRefreshingNearby = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (mounted) {
      setState(() => _isRefreshingNearby = false);
    }
  }

  void _open(String route) {
    context.push(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70),
        child: SizedBox(
          height: 56,
          child: FloatingActionButton.extended(
            onPressed: () => _open(AppRoutes.turfList),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 8,
            extendedPadding: const EdgeInsets.symmetric(horizontal: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            icon: const Icon(Icons.add_rounded, size: 24),
            label: const Text(
              'Create Match',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const _Play11BottomNavigation(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 112),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    _HomeHeader(
                      onNotificationsTap: () => _open(AppRoutes.notifications),
                      onProfileTap: () => _open(AppRoutes.profile),
                    ),
                    const SizedBox(height: 24),
                    const _SearchField(),
                    const SizedBox(height: 24),
                    _SectionHeader(
                      title: 'Urgent Matches',
                      icon: Icons.local_fire_department_rounded,
                      iconColor: AppColors.accent,
                      trailing: _isRefreshingNearby
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : null,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 174,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        itemCount: _urgentMatches.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          return _UrgentMatchCard(
                            match: _urgentMatches[index],
                            onJoin: () => _open(AppRoutes.matchDetails),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    const _SectionHeader(title: 'Choose Your Play Mode'),
                    const SizedBox(height: 12),
                    _PlayModeCard(
                      icon: Icons.sports_cricket_rounded,
                      title: 'Solo Player',
                      subtitle: 'Find nearby matches',
                      color: AppColors.primary,
                      onTap: () => _open(AppRoutes.nearbyMatches),
                    ),
                    const SizedBox(height: 12),
                    _PlayModeCard(
                      icon: Icons.groups_rounded,
                      title: 'Need Players',
                      subtitle: 'Create team and invite players',
                      color: AppColors.secondary,
                      onTap: () => _open(AppRoutes.turfList),
                    ),
                    const SizedBox(height: 12),
                    _PlayModeCard(
                      icon: Icons.sports_kabaddi_rounded,
                      title: 'Need Opponent',
                      subtitle: 'Find another team',
                      color: AppColors.accent,
                      onTap: () => _open(AppRoutes.turfList),
                    ),
                    const SizedBox(height: 24),
                    const _SectionHeader(title: 'Nearby Matches'),
                    const SizedBox(height: 12),
                    ..._nearbyMatches.map(
                      (match) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _NearbyMatchCard(
                          match: match,
                          onJoin: () => _open(AppRoutes.matchDetails),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.onNotificationsTap,
    required this.onProfileTap,
  });

  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello Jaydev',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Find your next cricket match',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        _IconCircleButton(
          icon: Icons.notifications_none_rounded,
          onTap: onNotificationsTap,
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: const ColoredBox(
                color: Color(0xFFEAFBF1),
                child: Icon(
                  Icons.person_rounded,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border),
      ),
      child: const Row(
        children: [
          SizedBox(width: 16),
          Icon(Icons.search_rounded, color: AppColors.textSecondary, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search turf, matches or players',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.my_location_rounded, color: AppColors.primary, size: 22),
          SizedBox(width: 16),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.icon,
    this.iconColor,
    this.trailing,
  });

  final String title;
  final IconData? icon;
  final Color? iconColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _UrgentMatchCard extends StatelessWidget {
  const _UrgentMatchCard({
    required this.match,
    required this.onJoin,
  });

  final _UrgentMatch match;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 236,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.flash_on_rounded,
                  color: AppColors.accent,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  match.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _MetaLine(icon: Icons.schedule_rounded, text: match.time),
          const SizedBox(height: 8),
          _MetaLine(icon: Icons.location_on_rounded, text: match.distance),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Players: ${match.players}',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _JoinButton(onPressed: onJoin),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlayModeCard extends StatelessWidget {
  const _PlayModeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NearbyMatchCard extends StatelessWidget {
  const _NearbyMatchCard({
    required this.match,
    required this.onJoin,
  });

  final _NearbyMatch match;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFEAFBF1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.stadium_rounded,
              color: AppColors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  match.turfName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    _CompactMeta(icon: Icons.schedule_rounded, text: match.time),
                    _CompactMeta(
                      icon: Icons.location_on_rounded,
                      text: match.distance,
                    ),
                    _CompactMeta(icon: Icons.group_rounded, text: match.players),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _JoinButton(onPressed: onJoin),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 17),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _CompactMeta extends StatelessWidget {
  const _CompactMeta({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 15),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _JoinButton extends StatelessWidget {
  const _JoinButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Join',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _IconCircleButton extends StatelessWidget {
  const _IconCircleButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, color: AppColors.textPrimary, size: 24),
        ),
      ),
    );
  }
}

class _Play11BottomNavigation extends StatelessWidget {
  const _Play11BottomNavigation();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 70,
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.border),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: Icons.home_rounded, label: 'Home', isActive: true),
            _NavItem(icon: Icons.sports_cricket_rounded, label: 'Matches'),
            _NavItem(icon: Icons.chat_bubble_rounded, label: 'Chat'),
            _NavItem(icon: Icons.person_rounded, label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 68,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isActive ? AppColors.primary : AppColors.textSecondary,
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _UrgentMatch {
  const _UrgentMatch({
    required this.title,
    required this.time,
    required this.distance,
    required this.players,
  });

  final String title;
  final String time;
  final String distance;
  final String players;
}

class _NearbyMatch {
  const _NearbyMatch({
    required this.turfName,
    required this.time,
    required this.distance,
    required this.players,
  });

  final String turfName;
  final String time;
  final String distance;
  final String players;
}

const _urgentMatches = [
  _UrgentMatch(
    title: 'Need 2 Players',
    time: 'Today • 7 PM',
    distance: '2 km away',
    players: '8/10',
  ),
  _UrgentMatch(
    title: 'Need 1 Bowler',
    time: 'Today • 8 PM',
    distance: '3.5 km away',
    players: '10/11',
  ),
  _UrgentMatch(
    title: 'Need 3 Players',
    time: 'Tomorrow • 6 AM',
    distance: '4 km away',
    players: '7/10',
  ),
];

const _nearbyMatches = [
  _NearbyMatch(
    turfName: 'Greenfield Cricket Turf',
    time: 'Today • 7 PM',
    distance: '2 km',
    players: '8/10',
  ),
  _NearbyMatch(
    turfName: 'Skyline Sports Arena',
    time: 'Today • 9 PM',
    distance: '3.2 km',
    players: '9/11',
  ),
  _NearbyMatch(
    turfName: 'Victory Box Cricket',
    time: 'Tomorrow • 6 AM',
    distance: '4.8 km',
    players: '6/10',
  ),
];
