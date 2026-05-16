import 'package:flutter_test/flutter_test.dart';
import 'package:shiftops_home2_brantford/core/utils/pass_on_formatter.dart';

void main() {
  test('formats pass-on entries using property style', () {
    const formatter = PassOnFormatter();

    final output = formatter.formatEntry(
      roomNumber: '412',
      guestLastName: 'Smith',
      guestFirstName: 'John',
      noteText: 'guest requested late checkout',
      updateText: 'approved for 11:30 AM',
      followUpTarget: 'AM shift',
    );

    expect(output, contains('412 - SMITH, John — guest requested late checkout'));
    expect(output, contains('UPDATE: approved for 11:30 AM'));
    expect(output, contains('AM shift please follow up'));
  });
}
