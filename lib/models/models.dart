enum TransportType { bus, train }
enum ServiceStatus { running, delayed, noService }

class RouteOption {
  final String routeNumber;
  final String from;
  final String to;
  final String via;
  final int durationMin;
  final int fareRs;
  final int frequencyMin;
  final TransportType type;
  final ServiceStatus status;
  final String? lineName;

  const RouteOption({
    required this.routeNumber,
    required this.from,
    required this.to,
    required this.via,
    required this.durationMin,
    required this.fareRs,
    required this.frequencyMin,
    required this.type,
    required this.status,
    this.lineName,
  });
}

class DepartureEntry {
  final String routeNumber;
  final String destination;
  final String via;
  final String scheduledTime;
  final int minutesAway;
  final String passingLocation;
  final bool isDelayed;
  final bool isLate;
  final bool isOnTime;

  const DepartureEntry({
    required this.routeNumber,
    required this.destination,
    required this.via,
    required this.scheduledTime,
    required this.minutesAway,
    required this.passingLocation,
    this.isDelayed = false,
    this.isLate = false,
    this.isOnTime = false,
  });
}

class NextBusInfo {
  final int minutesAway;
  final String scheduledTime;
  final String stand;
  final String busStand;

  const NextBusInfo({
    required this.minutesAway,
    required this.scheduledTime,
    required this.stand,
    required this.busStand,
  });
}

class DelayAlert {
  final String reason;
  final int expectedInMin;
  final String scheduledTime;

  const DelayAlert({
    required this.reason,
    required this.expectedInMin,
    required this.scheduledTime,
  });
}

class RecentSearch {
  final String from;
  final String to;
  final String routeNumber;
  final TransportType type;
  final String timeLabel;
  final String? lineName;

  const RecentSearch({
    required this.from,
    required this.to,
    required this.routeNumber,
    required this.type,
    required this.timeLabel,
    this.lineName,
  });
}

// Sample data
class SampleData {
  static const List<RecentSearch> recentSearches = [
    RecentSearch(
      from: 'Kottawa',
      to: 'Pettah',
      routeNumber: '138',
      type: TransportType.bus,
      timeLabel: 'Last searched just now',
    ),
    RecentSearch(
      from: 'Kottawa',
      to: 'Pettah',
      routeNumber: 'Main Line',
      type: TransportType.train,
      timeLabel: 'Last searched yesterday',
      lineName: 'Main Line',
    ),
  ];

  static const List<RouteOption> busRoutes = [
    RouteOption(
      routeNumber: '138',
      from: 'Kottawa',
      to: 'Pettah',
      via: 'High Level Road',
      durationMin: 3,
      fareRs: 120,
      frequencyMin: 5,
      type: TransportType.bus,
      status: ServiceStatus.running,
    ),
    RouteOption(
      routeNumber: '138',
      from: 'Homagama',
      to: 'Pettah',
      via: 'High Level Road',
      durationMin: 8,
      fareRs: 120,
      frequencyMin: 10,
      type: TransportType.bus,
      status: ServiceStatus.running,
    ),
  ];

  static const List<RouteOption> trainRoutes = [
    RouteOption(
      routeNumber: 'KVL',
      from: 'Kottawa',
      to: 'Colombo Fort',
      via: 'Kelani Valley Line',
      durationMin: 58,
      fareRs: 60,
      frequencyMin: 20,
      type: TransportType.train,
      status: ServiceStatus.running,
      lineName: 'Kelani Valley Line',
    ),
  ];

  static const NextBusInfo nextBusOnTime = NextBusInfo(
    minutesAway: 3,
    scheduledTime: '8.57 AM',
    stand: 'Stand A',
    busStand: 'Kottawa Bus Stand',
  );

  static const DelayAlert delayAlert = DelayAlert(
    reason: 'Due to heavy traffic near Makubura',
    expectedInMin: 3,
    scheduledTime: '8.57 AM',
  );

  static const List<DepartureEntry> onTimeDepartures = [
    DepartureEntry(
      routeNumber: '138',
      destination: 'Pettah',
      via: 'High Level Road',
      scheduledTime: '9:05 AM',
      minutesAway: 8,
      passingLocation: 'Passing Makumbura',
      isOnTime: true,
    ),
    DepartureEntry(
      routeNumber: '138',
      destination: 'Pettah',
      via: 'High Level Road',
      scheduledTime: '9:15 AM',
      minutesAway: 14,
      passingLocation: 'Passing Homagama',
      isOnTime: true,
    ),
    DepartureEntry(
      routeNumber: '138',
      destination: 'Pettah',
      via: 'High Level Road',
      scheduledTime: '9:30 AM',
      minutesAway: 24,
      passingLocation: 'Current at Homagama',
      isLate: true,
    ),
  ];

  static const List<DepartureEntry> delayedDepartures = [
    DepartureEntry(
      routeNumber: '138',
      destination: 'Pettah',
      via: 'High Level Road',
      scheduledTime: '9:15 AM',
      minutesAway: 14,
      passingLocation: 'Passing Makumbura',
      isDelayed: true,
    ),
    DepartureEntry(
      routeNumber: '138',
      destination: 'Pettah',
      via: 'High Level Road',
      scheduledTime: '9:25 AM',
      minutesAway: 15,
      passingLocation: 'Passing Homagama',
      isDelayed: true,
    ),
  ];
}
