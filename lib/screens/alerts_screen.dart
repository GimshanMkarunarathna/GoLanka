import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Alerts'),
        bottom: TabBar(
          controller: _tab,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          tabs: const [Tab(text: 'Active'), Tab(text: 'History')],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          _AlertsList(alerts: _activeAlerts),
          _AlertsList(alerts: _historyAlerts),
        ],
      ),
    );
  }
}

final _activeAlerts = [
  _AlertData(
    icon: Icons.warning_amber_rounded,
    color: AppColors.delayRed,
    bg: AppColors.delayBg,
    route: '138 — Kottawa → Pettah',
    title: 'Service Delayed',
    body: 'Heavy traffic near Makumbura. Expected delay: 12 min.',
    time: 'Just now',
    isActive: true,
  ),
  _AlertData(
    icon: Icons.traffic_rounded,
    color: AppColors.lateOrange,
    bg: Color(0xFFFFF7ED),
    route: 'Kelani Valley Line',
    title: 'Train Running Late',
    body: 'Kottawa → Colombo Fort train delayed by 8 minutes.',
    time: '5 min ago',
    isActive: true,
  ),
  _AlertData(
    icon: Icons.construction_rounded,
    color: AppColors.busBlue,
    bg: Color(0xFFEFF6FF),
    route: '122 — Via High Level Road',
    title: 'Route Diversion',
    body: 'Bus 122 diverted via Nugegoda due to road works near Maharagama.',
    time: '18 min ago',
    isActive: true,
  ),
];

final _historyAlerts = [
  _AlertData(
    icon: Icons.check_circle_outline_rounded,
    color: AppColors.onTime,
    bg: AppColors.nextBusBg,
    route: '138 — Kottawa → Pettah',
    title: 'Service Resumed',
    body: 'Bus 138 back on schedule. All delays cleared.',
    time: 'Yesterday, 5:32 PM',
    isActive: false,
  ),
  _AlertData(
    icon: Icons.warning_amber_rounded,
    color: AppColors.textSecondary,
    bg: AppColors.background,
    route: 'EX1-01 — Via Expressway',
    title: 'Service Delay (Resolved)',
    body: 'Expressway bus was delayed 20 min due to accident.',
    time: 'Yesterday, 8:10 AM',
    isActive: false,
  ),
];

class _AlertsList extends StatelessWidget {
  final List<_AlertData> alerts;
  const _AlertsList({required this.alerts});

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.notifications_off_outlined,
                size: 64, color: AppColors.textSecondary),
            SizedBox(height: 16),
            Text('No alerts',
                style:
                    TextStyle(color: AppColors.textSecondary, fontSize: 16)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: alerts.length,
      itemBuilder: (_, i) => _AlertCard(data: alerts[i])
          .animate(delay: Duration(milliseconds: 80 * i))
          .fadeIn(duration: 350.ms)
          .slideY(begin: 0.08),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final _AlertData data;
  const _AlertCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: data.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: data.color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(data.icon, color: data.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.route,
                        style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500)),
                    Text(data.title,
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: data.isActive
                                ? AppColors.textPrimary
                                : AppColors.textSecondary)),
                  ],
                ),
              ),
              Text(data.time,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 10),
          Text(data.body,
              style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4)),
          if (data.isActive) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: data.color.withOpacity(0.4)),
                      foregroundColor: data.color,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('View Alternatives',
                        style: TextStyle(fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side:
                          const BorderSide(color: AppColors.cardBorder),
                      foregroundColor: AppColors.textSecondary,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Dismiss',
                        style: TextStyle(fontSize: 13)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AlertData {
  final IconData icon;
  final Color color;
  final Color bg;
  final String route;
  final String title;
  final String body;
  final String time;
  final bool isActive;
  const _AlertData({
    required this.icon,
    required this.color,
    required this.bg,
    required this.route,
    required this.title,
    required this.body,
    required this.time,
    required this.isActive,
  });
}
