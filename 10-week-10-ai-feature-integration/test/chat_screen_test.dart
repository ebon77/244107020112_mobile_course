import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ai_feature_integration/features/chat_screen.dart';

void main() {
  testWidgets('Chat screen renders initial messages and input field', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ChatScreen(),
        ),
      ),
    );

    expect(find.text('AI Chat Assistant'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.textContaining('Halo! Saya asisten AI Anda'), findsOneWidget);
  });
}
