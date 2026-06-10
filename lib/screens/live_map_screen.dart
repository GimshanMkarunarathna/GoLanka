import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class LiveMapScreen extends StatefulWidget {
  final RouteOption route;
  const LiveMapScreen({super.key, required this.route});

  @override
  State<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends State<LiveMapScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  bool _isTracking = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // App bar
          Container(
            color: AppColors.primary,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.directions_bus_rounded,
                        color: Colors.white, size: 26),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.busBlue,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        widget.route.routeNumber,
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
                            '${widget.route.from} → ${widget.route.to}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Via ${widget.route.via}',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.refresh_rounded,
                        color: Colors.white, size: 22),
                  ],
                ),
              ),
            ),
          ),

          // Map area
          Expanded(
            child: Stack(
              children: [
                // Background map
                Container(
                  color: const Color(0xFFE8EEE8),
                  child: CustomPaint(
                    painter: _LiveMapPainter(
                      pulseValue: _pulseController.value,
                    ),
                    child: AnimatedBuilder(
                      animation: _pulseController,
                      builder: (_, __) => CustomPaint(
                        painter: _LiveMapPainter(
                          pulseValue: _pulseController.value,
                        ),
                      ),
                    ),
                  ),
                ),

                // Live tracking badge
                if (_isTracking)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedBuilder(
                            animation: _pulseController,
                            builder: (_, __) => Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(
                                    0.5 + 0.5 * _pulseController.value),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 400.ms),
                  ),
              ],
            ),
          ),

          // Bottom info panel
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(22)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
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
                const SizedBox(height: 18),
                _StopRow(
                    label: 'Next Stop',
                    stop: 'Maharagama',
                    minutesAway: 7,
                    color: AppColors.onTime),
                const Divider(height: 20),
                _StopRow(
                    label: 'After Stop',
                    stop: 'Nugegoda',
                    minutesAway: 16,
                    color: AppColors.textSecondary),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _InfoColumn(
                        label: 'Arrive Pettah',
                        value: '10:36 AM (54 min)'),
                    _InfoColumn(
                        label: 'Total Fare',
                        value: 'Rs. 120',
                        align: CrossAxisAlignment.end),
                  ],
                ),
                const SizedBox(height: 16),
                SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColors.cardBorder, width: 1.5),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.notifications_outlined,
                            color: AppColors.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () =>
                                setState(() => _isTracking = !_isTracking),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _isTracking
                                  ? AppColors.delayRed
                                  : AppColors.primary,
                            ),
                            child: Text(
                              _isTracking ? 'Stop Tracking' : 'Track My Ride',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StopRow extends StatelessWidget {
  final String label;
  final String stop;
  final int minutesAway;
  final Color color;

  const _StopRow({
    required this.label,
    required this.stop,
    required this.minutesAway,
    required this.color,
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
              fontSize: 16, fontWeight: FontWeight.w700, color: color),
        ),
      ],
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;
  final CrossAxisAlignment align;

  const _InfoColumn({
    required this.label,
    required this.value,
    this.align = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12, color: AppColors.textSecondary)),
        Text(value,
            style:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _LiveMapPainter extends CustomPainter {
  final double pulseValue;
  _LiveMapPainter({required this.pulseValue});

  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    // Grid roads
    for (int i = 1; i < 9; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 9),
        Offset(size.width, size.height * i / 9),
        roadPaint,
      );
    }
    for (int i = 1; i < 7; i++) {
      canvas.drawLine(
        Offset(size.width * i / 7, 0),
        Offset(size.width * i / 7, size.height),
        roadPaint,
      );
    }

    // Route path (blue)
    final routePaint = Paint()
      ..color = AppColors.busBlue
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(size.width * 0.72, size.height * 0.88);
    path.cubicTo(
      size.width * 0.58, size.height * 0.72,
      size.width * 0.42, size.height * 0.48,
      size.width * 0.18, size.height * 0.12,
    );
    canvas.drawPath(path, routePaint);

    // Destination pin
    final pinShadow = Paint()
      ..color = Colors.black26
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawCircle(
        Offset(size.width * 0.18, size.height * 0.12 + 4), 12, pinShadow);

    final pinPaint = Paint()..color = Colors.red;
    canvas.drawCircle(
        Offset(size.width * 0.18, size.height * 0.12), 12, pinPaint);
    final pinCenter = Paint()..color = Colors.white;
    canvas.drawCircle(
        Offset(size.width * 0.18, size.height * 0.12), 5, pinCenter);

    // Animated bus location
    final busX = size.width * 0.72;
    final busY = size.height * 0.88;

    // Pulse ring
    final pulsePaint = Paint()
      ..color = AppColors.primary.withOpacity(0.3 * (1 - pulseValue))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(
        Offset(busX, busY), 16 + 12 * pulseValue, pulsePaint);

    // Bus dot
    final busPaint = Paint()..color = AppColors.primary;
    canvas.drawCircle(Offset(busX, busY), 14, busPaint);
    final busArrow = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(busX, busY), 6, busArrow);

    // Route label
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '53 min',
        style: TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    final labelRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.42),
      width: textPainter.width + 20,
      height: 28,
    );
    final labelPaint = Paint()..color = AppColors.busBlue;
    canvas.drawRRect(
      RRect.fromRectAndRadius(labelRect, const Radius.circular(14)),
      labelPaint,
    );
    textPainter.paint(
      canvas,
      Offset(labelRect.left + 10, labelRect.top + 6),
    );
  }

  @override
  bool shouldRepaint(_LiveMapPainter old) => old.pulseValue != pulseValue;
}
