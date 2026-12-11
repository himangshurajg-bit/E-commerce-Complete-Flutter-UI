import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop/main.dart';
import 'package:shop/route/route_constants.dart';
import 'package:shop/route/router.dart' as router;

void main() {
  testWidgets('Shop app boots to onboarding', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.byType(MyApp), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump();
    expect(find.text('Skip'), findsOneWidget);
  });

  testWidgets('unknown route shows Not found, not onboarding',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: router.generateRoute,
        initialRoute: '/no-such-route-xyz',
      ),
    );
    await tester.pump();
    expect(find.text('Not found'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);
  });

  testWidgets('login route resolves to the login form',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: router.generateRoute,
        initialRoute: logInScreenRoute,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump();
    expect(find.text('Log in'), findsOneWidget);
  });
}
