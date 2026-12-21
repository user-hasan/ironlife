import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ironlife/app/app.dart';

void main() {
  testWidgets('splash screen renders and navigates to home after 6 seconds', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: IronlifeApp()));
    await tester.pump();

    expect(find.byType(Scaffold), findsOneWidget);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();

    expect(find.text('The app is under development'), findsOneWidget);
  });
}
