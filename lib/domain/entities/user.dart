enum UserRole {
  agent,
  nightAuditor,
  hkManager,
  maintenance,
  salesDirector,
  gsm,
  gm,
  admin,
  regional,
}

class User {
  const User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.displayName,
    this.preferredShift,
    this.isActive = true,
  });

  final String id;
  final String email;
  final String fullName;
  final String? displayName;
  final UserRole role;
  final String? preferredShift;
  final bool isActive;

  bool get canManageEscalations => role == UserRole.gsm || role == UserRole.gm || role == UserRole.admin;
  bool get canManageDnr => role == UserRole.gm || role == UserRole.admin;
  bool get canExportAuditLogs => role == UserRole.gm || role == UserRole.admin;
}
