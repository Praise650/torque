import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torque/ui/map/booking_sheet.dart';
import 'package:torque/ui/map/map_places.dart';

void main() {
  testWidgets('confirm is disabled until an available slot is picked', (
    tester,
  ) async {
    BookingSlot? confirmed;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BookingSheet(
            place: sampleMapPlaces.first,
            days: sampleBookingDays,
            onConfirm: (s) => confirmed = s,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Choose a time'));
    expect(confirmed, isNull);

    // 9:30 on Thursday is unavailable.
    await tester.tap(find.text('9:30'));
    await tester.pump();
    expect(find.text('Choose a time'), findsOneWidget);

    await tester.tap(find.text('11:00'));
    await tester.pump();
    await tester.tap(find.text('Confirm Thu 11:00'));
    expect(confirmed?.id, 'thu-1100');
  });
}
