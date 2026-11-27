import 'package:flutter_test/flutter_test.dart';

import 'package:pettitude_tracker/features/dashboard/domain/dashboard_summary.dart';

void main() {
  test('empty summary has no entries', () {
    final summary = DashboardSummary.empty();

    expect(summary.totalPets, 0);
    expect(summary.timeline, isEmpty);
  });
}
