class PassOnFormatter {
  const PassOnFormatter();

  String formatEntry({
    String? roomNumber,
    String? guestLastName,
    String? guestFirstName,
    required String noteText,
    String? updateText,
    String? followUpTarget,
  }) {
    final buffer = StringBuffer();
    final room = roomNumber == null || roomNumber.isEmpty ? 'NO ROOM' : roomNumber;
    final lastName = guestLastName == null || guestLastName.isEmpty
        ? 'GUEST'
        : guestLastName.toUpperCase();
    final firstName = guestFirstName == null || guestFirstName.isEmpty ? '' : ', $guestFirstName';

    buffer.write('$room - $lastName$firstName — $noteText');
    if (updateText != null && updateText.isNotEmpty) {
      buffer.write('\nUPDATE: $updateText');
    }
    if (followUpTarget != null && followUpTarget.isNotEmpty) {
      buffer.write('\n$followUpTarget please follow up');
    }
    return buffer.toString();
  }
}
