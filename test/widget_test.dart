import 'package:erc_admin/data/sample_data.dart';
import 'package:erc_admin/main.dart';
import 'package:erc_admin/models/paramedic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('certificate status depends on days left', () {
    final expired = Certification(
      name: 'CPR',
      expiryDate: AppData.daysFromToday(-1),
    );
    final soon = Certification(
      name: 'CPR',
      expiryDate: AppData.daysFromToday(10),
    );
    final valid = Certification(
      name: 'CPR',
      expiryDate: AppData.daysFromToday(90),
    );

    expect(expired.status, CertStatus.expired);
    expect(soon.status, CertStatus.expiringSoon);
    expect(valid.status, CertStatus.valid);
  });

  test('filters and search', () {
    expect(
      AppData.searchParamedics('', 'All').length,
      AppData.totalParamedics(),
    );
    expect(
      AppData.searchParamedics('', 'On duty').length,
      AppData.onDutyCount(),
    );
    expect(AppData.searchParamedics('tripoli', 'All').length, 2);
  });

  testWidgets('wrong login shows an error', (tester) async {
    await tester.pumpWidget(const ErcAdminApp());

    await tester.enterText(find.byType(TextField).at(0), 'admin');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.text('Log in'));
    await tester.pump();

    expect(find.text('Wrong username or password.'), findsOneWidget);
  });

  testWidgets('correct login opens the dashboard', (tester) async {
    await tester.pumpWidget(const ErcAdminApp());

    await tester.enterText(find.byType(TextField).at(0), AppData.demoUsername);
    await tester.enterText(find.byType(TextField).at(1), AppData.demoPassword);
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Admin'), findsOneWidget);
    expect(find.text('Total paramedics'), findsOneWidget);
  });
}
