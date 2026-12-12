import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ironlife/app/app.dart';

void main() {
  testWidgets('splash screen shows IRONLIFE branding', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: IronlifeApp()));
    await tester.pumpAndSettle();

    expect(find.text('IRONLIFE'), findsWidgets);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('continue navigates from splash to home', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: IronlifeApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('The app is under development'), findsOneWidget);
  });
}
