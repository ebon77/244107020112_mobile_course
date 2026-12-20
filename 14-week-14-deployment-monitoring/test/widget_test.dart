import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week14_deployment_monitoring/main.dart';

void main() {
  testWidgets('DeploymentHomePage renders successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Week 14 Deployment & Monitoring'), findsOneWidget);
    expect(find.text('Candidate Release: v1.0.0+2'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('Counter: 1'), findsOneWidget);
  });
}
