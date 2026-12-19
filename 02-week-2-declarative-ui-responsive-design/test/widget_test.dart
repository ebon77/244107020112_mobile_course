import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('ProfileApp renders profile card', (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.byType(ProfileCard), findsOneWidget);
    expect(find.text('Muhammad Shabran'), findsOneWidget);
    expect(find.text('244107020112'), findsOneWidget);
  });
}
