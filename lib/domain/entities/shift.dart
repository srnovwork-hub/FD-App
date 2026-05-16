import '../../core/constants/app_constants.dart';

enum ShiftType { am, pm, na }

class Shift {
  const Shift({
    required this.id,
    required this.propertyId,
    required this.shiftType,
    required this.shiftDate,
    required this.agentId,
    this.startTime,
    this.endTime,
    this.passOnAcknowledged = false,
    this.checklistCompleted = false,
    this.statsOccupancy,
    this.statsArrivals,
    this.statsPendingDepartures,
    this.statsDeparted,
    this.statsPickups = AppConstants.defaultPickups,
    this.passOnSubmitted = false,
  });

  final String id;
  final String propertyId;
  final ShiftType shiftType;
  final DateTime shiftDate;
  final String agentId;
  final DateTime? startTime;
  final DateTime? endTime;
  final bool passOnAcknowledged;
  final bool checklistCompleted;
  final int? statsOccupancy;
  final int? statsArrivals;
  final int? statsPendingDepartures;
  final int? statsDeparted;
  final String statsPickups;
  final bool passOnSubmitted;

  bool get requiresStatsHeader => shiftType == ShiftType.na;
}
