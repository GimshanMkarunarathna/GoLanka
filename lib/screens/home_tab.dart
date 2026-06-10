import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';
import 'route_options_screen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  void _onSearch() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const RouteOptionsScreen(from: 'Kottawa', to: 'Pettah'),
    ));
  }

  void _onRecentTap(RecentSearch search) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) =>
          RouteOptionsScreen(from: search.from, to: search.to),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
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
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.notifications_outlined, size: 26),
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                                color: AppColors.delayRed,
                                shape: BoxShape.circle),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Text(
                  'Where are you going?',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              const SizedBox(height: 20),

              // Journey planner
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
                              from: 'Kottawa', to: 'Pettah', initialTab: 1),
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
                              from: 'Kottawa', to: 'Pettah', initialTab: 2),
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
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 4),
                  child: _RecentSearchCard(
                    search: search,
                    onTap: () => _onRecentTap(search),
                  ),
                )
                    .animate(
                        delay: Duration(milliseconds: 200 + e.key * 80))
                    .fadeIn(duration: 400.ms)
                    .slideX(begin: 0.05);
              }),

              const SizedBox(height: 20),

              // Nearby stops section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const SectionHeader(title: 'Nearby Stops'),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: const [
                    _NearbyStopCard(
                        name: 'Kottawa\nBus Stand',
                        distance: '120m',
                        lines: ['138', '122']),
                    _NearbyStopCard(
                        name: 'Kottawa\nRailway',
                        distance: '350m',
                        lines: ['KVL']),
                    _NearbyStopCard(
                        name: 'Homagama\nJunction',
                        distance: '1.2km',
                        lines: ['138', 'EX1']),
                  ],
                ),
              ).animate(delay: 250.ms).fadeIn(duration: 450.ms),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Journey planner widget ─────────────────────────────────────────────────

class _JourneyPlannerCard extends StatelessWidget {
  final VoidCallback onSearch;
  const _JourneyPlannerCard({required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF3A5A36),
      ),
      child: Stack(
        children: [
          // Decorative map-like lines in background
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CustomPaint(
              painter: _MapBgPainter(),
              child: const SizedBox(height: 220, width: double.infinity),
            ),
          ),
          Padding(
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
                          fontWeight: FontWeight.w700),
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
                _InputField(
                  label: 'From',
                  hint: 'Current Location',
                  leading: _DotConnector(),
                ),
                // Swap button
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.swap_vert_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
                _InputField(
                  label: 'To',
                  hint: 'Select Destination',
                  leading: const Icon(Icons.location_on_rounded,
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
        ],
      ),
    );
  }
}

class _MapBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (int i = 0; i < 6; i++) {
      canvas.drawLine(Offset(0, size.height * i / 5),
          Offset(size.width, size.height * i / 5), p);
    }
    for (int i = 0; i < 5; i++) {
      canvas.drawLine(Offset(size.width * i / 4, 0),
          Offset(size.width * i / 4, size.height), p);
    }
    final rp = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(size.width * 0.7, size.height)
      ..cubicTo(size.width * 0.5, size.height * 0.7, size.width * 0.3,
          size.height * 0.4, size.width * 0.1, 0);
    canvas.drawPath(path, rp);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _DotConnector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 9,
            height: 9,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
        Container(width: 2, height: 5, color: AppColors.primary),
        Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
        Container(width: 2, height: 5, color: AppColors.primary),
        Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
                color: AppColors.primary, shape: BoxShape.circle)),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final String hint;
  final Widget leading;
  const _InputField(
      {required this.label, required this.hint, required this.leading});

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
          SizedBox(width: 24, child: leading),
          const SizedBox(width: 12),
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

// ── Recent search card ─────────────────────────────────────────────────────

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
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Icon(
              isBus
                  ? Icons.directions_bus_rounded
                  : Icons.train_rounded,
              color:
                  isBus ? AppColors.busBlue : AppColors.trainGreen,
              size: 26,
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color:
                    isBus ? AppColors.busBlue : AppColors.trainGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                search.lineName ?? search.routeNumber,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700),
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
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(search.timeLabel,
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary)),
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

// ── Nearby stop card ────────────────────────────────────────────────────────

class _NearbyStopCard extends StatelessWidget {
  final String name;
  final String distance;
  final List<String> lines;
  const _NearbyStopCard(
      {required this.name,
      required this.distance,
      required this.lines});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_pin,
                  color: AppColors.primary, size: 14),
              const SizedBox(width: 4),
              Text(distance,
                  style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 6),
          Text(name,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700, height: 1.3)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            children: lines
                .map((l) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.busBlue,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(l,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700)),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
