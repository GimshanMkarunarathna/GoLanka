import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/shared_widgets.dart';
import 'live_map_screen.dart';

class ScheduleScreen extends StatefulWidget {
  final RouteOption route;
  final bool showDelay;

  const ScheduleScreen({
    super.key,
    required this.route,
    this.showDelay = false,
  });

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late bool _isDelayed;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _isDelayed = widget.showDelay;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Green header
          _ScheduleHeader(
            route: widget.route,
            tabController: _tabController,
            onToggleDelay: () => setState(() => _isDelayed = !_isDelayed),
          ),
          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _DeparturesTab(
                  route: widget.route,
                  isDelayed: _isDelayed,
                ),
                _RouteMapTab(route: widget.route),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleHeader extends StatelessWidget {
  final RouteOption route;
  final TabController tabController;
  final VoidCallback onToggleDelay;

  const _ScheduleHeader({
    required this.route,
    required this.tabController,
    required this.onToggleDelay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Nav row
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.directions_bus_rounded,
                      color: Colors.white, size: 26),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.busBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      route.routeNumber,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${route.from} → ${route.to}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          'Via ${route.via}',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: onToggleDelay,
                    child: const Icon(Icons.refresh_rounded,
                        color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Tab bar
            TabBar(
              controller: tabController,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 14),
              unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 14),
              tabs: const [
                Tab(text: 'Departures'),
                Tab(text: 'Route Map'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DeparturesTab extends StatelessWidget {
  final RouteOption route;
  final bool isDelayed;

  const _DeparturesTab({required this.route, required this.isDelayed});

  @override
  Widget build(BuildContext context) {
    if (isDelayed) {
      return _DelayedView(route: route);
    } else {
      return _OnTimeView(route: route);
    }
  }
}

class _OnTimeView extends StatelessWidget {
  final RouteOption route;
  const _OnTimeView({required this.route});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Next bus card
          _NextBusCard(info: SampleData.nextBusOnTime)
              .animate()
              .fadeIn(duration: 400.ms),
          const SizedBox(height: 24),
          const Text(
            'Later Buses',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...SampleData.onTimeDepartures
              .asMap()
              .entries
              .map((e) => DepartureCard(entry: e.value)
                  .animate(delay: Duration(milliseconds: 100 + e.key * 60))
                  .fadeIn(duration: 350.ms)),

          // Options section (full view)
          const SizedBox(height: 8),
          const Text(
            'Options',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ..._buildOptionCards(),

          const SizedBox(height: 8),
          const Text(
            'Train Options',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _TrainOptionCard(),

          const SizedBox(height: 8),
          const Text(
            'Route Info',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _RouteInfoRow(),
          const SizedBox(height: 16),
          _RefreshFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  List<Widget> _buildOptionCards() {
    return [
      _OptionDepartureCard(
        routeNumber: '122',
        color: AppColors.busBlue,
        destination: 'Pettah',
        via: 'Via High Level Road',
        scheduledTime: '8:57 AM',
        minutesAway: 3,
        passingLocation: 'Passing Makumbura',
        isOnTime: true,
      ),
      const SizedBox(height: 10),
      _OptionDepartureCard(
        routeNumber: 'EX1-01',
        color: Colors.red,
        destination: 'Pettah',
        via: 'Via Expressway',
        scheduledTime: '9:10 AM',
        minutesAway: 9,
        passingLocation: 'Current at Makubura',
        isOnTime: true,
      ),
      const SizedBox(height: 10),
    ];
  }
}

class _DelayedView extends StatelessWidget {
  final RouteOption route;
  const _DelayedView({required this.route});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Delay alert card
          _DelayAlertCard(alert: SampleData.delayAlert)
              .animate()
              .fadeIn(duration: 400.ms),
          const SizedBox(height: 24),
          const Text(
            'Upcoming Buses',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...SampleData.delayedDepartures
              .asMap()
              .entries
              .map((e) => DepartureCard(entry: e.value)
                  .animate(delay: Duration(milliseconds: 100 + e.key * 60))
                  .fadeIn(duration: 350.ms)),
          const SizedBox(height: 6),
          // No buses available card
          _NoBusesCard()
              .animate(delay: 300.ms)
              .fadeIn(duration: 400.ms),
          const SizedBox(height: 16),
          _RefreshFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _NextBusCard extends StatelessWidget {
  final NextBusInfo info;
  const _NextBusCard({required this.info});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.nextBusBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Next Bus',
                style: TextStyle(
                    fontSize: 13, color: AppColors.textSecondary),
              ),
              Text(
                info.scheduledTime,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${info.minutesAway} min',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Icon(Icons.wifi_tethering_rounded,
                  color: AppColors.primary, size: 28),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                info.busStand,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary),
              ),
              Text(
                info.stand,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DelayAlertCard extends StatelessWidget {
  final DelayAlert alert;
  const _DelayAlertCard({required this.alert});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.delayBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.delayRed.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded,
                  color: AppColors.delayRed, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Service Delayed',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                    ),
                    Text(
                      alert.reason,
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Expected in',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                  Text(
                    '${alert.expectedInMin} min',
                    style: const TextStyle(
                      color: AppColors.delayRed,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    alert.scheduledTime,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary),
                  ),
                  const Text(
                    'Updated just now',
                    style: TextStyle(
                        fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NoBusesCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.noServiceBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.directions_bus_rounded,
                  color: AppColors.busBlue, size: 26),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'No Buses Available',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: AppColors.textPrimary),
                  ),
                  Text(
                    'No upcoming buses for next 60 mins',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('View Alternative Routes'),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionDepartureCard extends StatelessWidget {
  final String routeNumber;
  final Color color;
  final String destination;
  final String via;
  final String scheduledTime;
  final int minutesAway;
  final String passingLocation;
  final bool isOnTime;

  const _OptionDepartureCard({
    required this.routeNumber,
    required this.color,
    required this.destination,
    required this.via,
    required this.scheduledTime,
    required this.minutesAway,
    required this.passingLocation,
    this.isOnTime = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                RouteNumberBadge(number: routeNumber, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(destination,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      Text(via,
                          style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                Text(
                  '$minutesAway',
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.onTime),
                ),
                const Text(
                  '\nmin',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onTime,
                      height: 1.2),
                ),
              ],
            ),
          ),
          Container(height: 1, color: AppColors.cardBorder),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(scheduledTime,
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.textSecondary)),
                Text(passingLocation,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                Text(
                  isOnTime ? 'On Time' : 'Delay',
                  style: TextStyle(
                    color: isOnTime ? AppColors.onTime : AppColors.delayRed,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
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

class _TrainOptionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                const Icon(Icons.train_rounded,
                    color: AppColors.trainGreen, size: 26),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Kelani Valley Line',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.trainGreen)),
                      Text('Colombo Fort',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                const Text(
                  '24',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.onTime),
                ),
                const Text(
                  '\nmin',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onTime,
                      height: 1.2),
                ),
              ],
            ),
          ),
          Container(height: 1, color: AppColors.cardBorder),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('9:30 AM',
                    style: TextStyle(
                        fontSize: 13, color: AppColors.textSecondary)),
                Text('Platform 2',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                Text(
                  'On Time',
                  style: TextStyle(
                      color: AppColors.onTime,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteInfoRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _InfoCell(label: 'First Bus', value: '5:30 AM')),
        const SizedBox(width: 10),
        Expanded(child: _InfoCell(label: 'Last Bus', value: '10:30 AM')),
        const SizedBox(width: 10),
        Expanded(child: _InfoCell(label: 'Frequency', value: '5 min')),
      ],
    );
  }
}

class _InfoCell extends StatelessWidget {
  final String label;
  final String value;
  const _InfoCell({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _RefreshFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.refresh_rounded,
              color: AppColors.textSecondary, size: 16),
          SizedBox(width: 8),
          Text(
            'Real-time data updated just now\nPull down to refresh',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 12, color: AppColors.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }
}

// Route Map tab
class _RouteMapTab extends StatelessWidget {
  final RouteOption route;
  const _RouteMapTab({required this.route});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Simulated map area
        Expanded(
          child: Stack(
            children: [
              Container(
                color: const Color(0xFFE8F0E8),
                child: CustomPaint(
                  painter: _MapPainter(),
                  child: Container(),
                ),
              ),
              // Route overlay info
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.busBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '53 min',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Bottom sheet info
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              _MapStopRow(
                label: 'Next Stop',
                stop: 'Maharagama',
                minutesAway: 7,
                isHighlighted: true,
              ),
              const Divider(height: 20),
              _MapStopRow(
                label: 'After Stop',
                stop: 'Nugegoda',
                minutesAway: 16,
                isHighlighted: false,
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Arrive Pettah',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      Text(
                        '10:36 AM (54 min)',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('Total Fare',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      Text(
                        'Rs. 120',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.cardBorder, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.notifications_outlined,
                        color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => LiveMapScreen(route: route),
                          ),
                        ),
                        child: const Text('Track My Ride'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MapStopRow extends StatelessWidget {
  final String label;
  final String stop;
  final int minutesAway;
  final bool isHighlighted;

  const _MapStopRow({
    required this.label,
    required this.stop,
    required this.minutesAway,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
            Text(stop,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700)),
          ],
        ),
        Text(
          '$minutesAway min',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: isHighlighted ? AppColors.onTime : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final routePaint = Paint()
      ..color = AppColors.busBlue
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Background road grid
    for (int i = 1; i < 8; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 8),
        Offset(size.width, size.height * i / 8),
        roadPaint,
      );
    }
    for (int i = 1; i < 6; i++) {
      canvas.drawLine(
        Offset(size.width * i / 6, 0),
        Offset(size.width * i / 6, size.height),
        roadPaint,
      );
    }

    // Route path
    final path = Path();
    path.moveTo(size.width * 0.75, size.height * 0.85);
    path.cubicTo(
      size.width * 0.6, size.height * 0.7,
      size.width * 0.4, size.height * 0.5,
      size.width * 0.2, size.height * 0.15,
    );
    canvas.drawPath(path, routePaint);

    // Destination pin
    final pinPaint = Paint()..color = Colors.red;
    canvas.drawCircle(
        Offset(size.width * 0.2, size.height * 0.15), 10, pinPaint);

    // Current location dot
    final locPaint = Paint()..color = Colors.grey;
    canvas.drawCircle(
        Offset(size.width * 0.75, size.height * 0.85), 8, locPaint);
  }

  @override
  bool shouldRepaint(_) => false;
}
