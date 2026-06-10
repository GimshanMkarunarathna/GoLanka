import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';
import 'schedule_screen.dart';

class RouteOptionsScreen extends StatefulWidget {
  final String from;
  final String to;
  final int initialTab;

  const RouteOptionsScreen({
    super.key,
    required this.from,
    required this.to,
    this.initialTab = 1, // 0=ALL, 1=BUS, 2=TRAIN
  });

  @override
  State<RouteOptionsScreen> createState() => _RouteOptionsScreenState();
}

class _RouteOptionsScreenState extends State<RouteOptionsScreen> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab;
  }

  List<RouteOption> get _displayedRoutes {
    if (_tabIndex == 0) {
      return [...SampleData.busRoutes, ...SampleData.trainRoutes];
    } else if (_tabIndex == 1) {
      return SampleData.busRoutes;
    } else {
      return SampleData.trainRoutes;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Green map header (Fixed overlap issue)
          SliverAppBar(
            expandedHeight: 170,
            pinned: true,
            backgroundColor: AppColors.primary,
            centerTitle: true,
            title: const Text(
              'Route Options',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 18),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.my_location_rounded, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 50),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.from,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Icon(Icons.arrow_forward_rounded,
                                    color: Colors.white, size: 22),
                              ),
                              Text(
                                widget.to,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Today, 14 May 2026',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Tab filter + content
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Filter tabs
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: _FilterTabs(
                    selectedIndex: _tabIndex,
                    onChanged: (i) => setState(() => _tabIndex = i),
                  ),
                ),
                const Divider(height: 1, color: AppColors.cardBorder),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: _displayedRoutes
                        .asMap()
                        .entries
                        .map((e) => _RouteCard(
                              route: e.value,
                              onViewLive: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => ScheduleScreen(
                                      route: e.value,
                                      showDelay: false,
                                    ),
                                  ),
                                );
                              },
                            )
                                .animate(
                                    delay:
                                        Duration(milliseconds: 100 + e.key * 80))
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: 0.1))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _FilterTabs({required this.selectedIndex, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Tab(label: 'ALL', index: 0, selected: selectedIndex == 0, onTap: onChanged),
        const SizedBox(width: 10),
        _Tab(
          label: 'BUS',
          index: 1,
          selected: selectedIndex == 1,
          icon: Icons.directions_bus_rounded,
          onTap: onChanged,
        ),
        const SizedBox(width: 10),
        _Tab(
          label: 'Train',
          index: 2,
          selected: selectedIndex == 2,
          icon: Icons.train_rounded,
          onTap: onChanged,
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final int index;
  final bool selected;
  final IconData? icon;
  final ValueChanged<int> onTap;

  const _Tab({
    required this.label,
    required this.index,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon,
                  size: 16,
                  color: selected ? Colors.white : AppColors.textPrimary),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  final RouteOption route;
  final VoidCallback onViewLive;

  const _RouteCard({required this.route, required this.onViewLive});

  @override
  Widget build(BuildContext context) {
    final isBus = route.type == TransportType.bus;
    final bgColor = isBus
        ? const Color(0xFFEEF2FF)
        : const Color(0xFFECFDF5);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isBus
                          ? Icons.directions_bus_rounded
                          : Icons.train_rounded,
                      color: isBus ? AppColors.busBlue : AppColors.trainGreen,
                      size: 26,
                    ),
                    const SizedBox(width: 10),
                    RouteNumberBadge(
                      number: isBus ? route.routeNumber : (route.lineName ?? route.routeNumber),
                      color: isBus ? AppColors.busBlue : AppColors.trainGreen,
                    ),
                    const Spacer(),
                    Text(
                      isBus ? 'Regular Bus' : 'Train',
                      style: TextStyle(
                        color: isBus ? AppColors.busBlue : AppColors.delayRed,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '${route.from} → ${route.to}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Via ${route.via}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Divider
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: AppColors.cardBorder),
          ),
          // Stats row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _StatCell(
                  value: '${route.durationMin}',
                  unit: 'min',
                  color: AppColors.onTime,
                ),
                _divider(),
                _StatCell(
                  value: 'Rs. ${route.fareRs}',
                  unit: 'Fare',
                ),
                _divider(),
                _StatCell(
                  value: 'Every ${route.frequencyMin} min',
                  unit: 'Frequency',
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: AppColors.cardBorder),
          ),
          // Running + View Live
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 16),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Running',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                OutlinedButton(
                  onPressed: onViewLive,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.busBlue),
                    foregroundColor: AppColors.busBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                  ),
                  child: const Text('View Live',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        height: 32,
        width: 1,
        color: AppColors.cardBorder,
        margin: const EdgeInsets.symmetric(horizontal: 12),
      );
}

class _StatCell extends StatelessWidget {
  final String value;
  final String unit;
  final Color? color;

  const _StatCell({
    required this.value,
    required this.unit,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: color ?? AppColors.textPrimary,
          ),
        ),
        Text(
          unit,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}