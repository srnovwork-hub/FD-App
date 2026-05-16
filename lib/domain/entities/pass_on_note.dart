enum PassOnSection {
  frontDesk,
  housekeeping,
  maintenance,
  arrivals,
  cooktop,
  coffeeHotWater,
  roomAvailability,
  extendedStay,
  escalation,
  incident,
  financial,
  groupCorporate,
  dnrAlert,
  qaAudit,
}

enum NotePriority { low, medium, high, urgent }

enum NoteStatus { open, resolved, awaitingResponse, actionRequired, fyiOnly, escalated }

class PassOnNote {
  const PassOnNote({
    required this.id,
    required this.propertyId,
    required this.shiftId,
    required this.authorId,
    required this.section,
    required this.noteText,
    required this.createdAt,
    this.roomNumber,
    this.guestLastName,
    this.guestFirstName,
    this.priority = NotePriority.low,
    this.status = NoteStatus.open,
    this.followUpTarget,
    this.isPinned = false,
    this.isCarriedForward = false,
    this.carryForwardCount = 0,
    this.resolutionNote,
  });

  final String id;
  final String propertyId;
  final String shiftId;
  final String authorId;
  final PassOnSection section;
  final String? roomNumber;
  final String? guestLastName;
  final String? guestFirstName;
  final String noteText;
  final NotePriority priority;
  final NoteStatus status;
  final String? followUpTarget;
  final bool isPinned;
  final bool isCarriedForward;
  final int carryForwardCount;
  final String? resolutionNote;
  final DateTime createdAt;

  bool get isOpen => status == NoteStatus.open || status == NoteStatus.awaitingResponse || status == NoteStatus.actionRequired;
  bool get shouldEscalate => priority == NotePriority.urgent || status == NoteStatus.escalated || carryForwardCount >= 2;
}
