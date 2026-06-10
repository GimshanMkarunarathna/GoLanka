import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';
import 'route_options_screen.dart';
import 'schedule_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bottomIndex = 0;
  final TextEditingController _destController = TextEditingController();

  @override
  void dispose() {
    _destController.dispose();
    super.dispose();
  }

  void _onSearch() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const RouteOptionsScreen(
          from: 'Kottawa',
          to: 'Pettah',
        ),
      ),
    );
  }

  void _onRecentTap(RecentSearch search) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteOptionsScreen(
          from: search.from,
          to: search.to,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: _BottomNav(
        currentIndex: _bottomIndex,
        onTap: (i) => setState(() => _bottomIndex = i),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.menu_rounded, size: 26),
                    Text(
                      'Good Morning',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Icon(Icons.notifications_outlined, size: 26),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Where are you going?',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              const SizedBox(height: 20),

              // Journey planner card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _JourneyPlannerCard(onSearch: _onSearch),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),

              const SizedBox(height: 28),

              // Quick access
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const SectionHeader(title: 'Quick Access'),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    QuickAccessCard(
                      icon: Icons.directions_bus_rounded,
                      label: 'Bus',
                      iconColor: AppColors.busBlue,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const RouteOptionsScreen(
                              from: 'Kottawa', to: 'Pettah'),
                        ),
                      ),
                    ),
                    QuickAccessCard(
                      icon: Icons.train_rounded,
                      label: 'Train',
                      iconColor: AppColors.trainGreen,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const RouteOptionsScreen(
                              from: 'Kottawa',
                              to: 'Pettah',
                              initialTab: 2),
                        ),
                      ),
                    ),
                    QuickAccessCard(
                      icon: Icons.favorite_rounded,
                      label: 'Favourites',
                      iconColor: Colors.redAccent,
                      onTap: () {},
                    ),
                    QuickAccessCard(
                      icon: Icons.access_time_rounded,
                      label: 'Recent',
                      iconColor: Colors.orange,
                      onTap: () {},
                    ),
                  ],
                ),
              ).animate(delay: 100.ms).fadeIn(duration: 500.ms),

              const SizedBox(height: 28),

              // Recent searches
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SectionHeader(
                  title: 'Recent Searches',
                  actionLabel: 'View all',
                  onAction: () {},
                ),
              ),
              const SizedBox(height: 14),
              ...SampleData.recentSearches.asMap().entries.map((e) {
                final search = e.value;
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: _RecentSearchCard(
                    search: search,
                    onTap: () => _onRecentTap(search),
                  ),
                )
                    .animate(delay: Duration(milliseconds: 200 + e.key * 80))
                    .fadeIn(duration: 400.ms)
                    .slideX(begin: 0.05);
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _JourneyPlannerCard extends StatelessWidget {
  final VoidCallback onSearch;
  const _JourneyPlannerCard({required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/map_bg.png'),
          fit: BoxFit.cover,
          onError: _onMapError,
        ),
        color: Color(0xFF4A6741),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black.withOpacity(0.35),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Plan Your Journey',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.my_location_rounded,
                      color: Colors.white, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // From field
            _InputField(
              icon: _dotColumn(),
              hint: 'Current Location',
              label: 'From',
              iconWidget: _dotColumn(),
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const SizedBox(height: 10),
                Positioned(
                  right: 0,
                  top: -22,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.swap_vert_rounded,
                        color: Colors.white, size: 22),
                  ),
                ),
              ],
            ),
            // To field
            _InputField(
              label: 'To',
              hint: 'Select Destination',
              iconWidget: const Icon(Icons.location_on_rounded,
                  color: Colors.redAccent, size: 22),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: onSearch,
                child: const Text('Search Routes'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void _onMapError(Object exception, StackTrace? stackTrace) {}

  Widget _dotColumn() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 8, height: 8,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
        Container(width: 2, height: 6, color: AppColors.primary),
        Container(
            width: 6, height: 6,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
        Container(width: 2, height: 6, color: AppColors.primary),
        Container(
            width: 4, height: 4,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final String hint;
  final Widget? iconWidget;
  final Widget? icon;

  const _InputField({
    required this.label,
    required this.hint,
    this.iconWidget,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(width: 26, child: iconWidget ?? icon),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textSecondary)),
                const SizedBox(height: 2),
                Text(hint,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentSearchCard extends StatelessWidget {
  final RecentSearch search;
  final VoidCallback onTap;
  const _RecentSearchCard({required this.search, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isBus = search.type == TransportType.bus;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Icon(
              isBus ? Icons.directions_bus_rounded : Icons.train_rounded,
              color: isBus ? AppColors.busBlue : AppColors.trainGreen,
              size: 26,
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isBus ? AppColors.busBlue : AppColors.trainGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                search.lineName ?? search.routeNumber,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${search.from} → ${search.to}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(search.timeLabel,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.warning_amber_rounded),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
