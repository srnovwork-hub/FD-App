enum ChecklistStatus { notStarted, inProgress, completed, skipped, pendingApproval }

class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.taskName,
    required this.category,
    this.description,
    this.priority = 'medium',
    this.estimatedMinutes,
    this.requiresPhoto = false,
    this.requiresNote = false,
    this.requiresManagerApproval = false,
    this.canSkip = true,
    this.isMandatory = false,
    this.status = ChecklistStatus.notStarted,
  });

  final String id;
  final String taskName;
  final String category;
  final String? description;
  final String priority;
  final int? estimatedMinutes;
  final bool requiresPhoto;
  final bool requiresNote;
  final bool requiresManagerApproval;
  final bool canSkip;
  final bool isMandatory;
  final ChecklistStatus status;

  bool get isComplete => status == ChecklistStatus.completed;
}
