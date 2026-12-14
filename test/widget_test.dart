import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Добавление в избранное и удаление', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Гуппи'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.text('В избранное добавлено: Гуппи'), findsOneWidget);
    expect(find.text('В избранном: 1'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_border), findsNothing);
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.text('В избранном пока пусто'), findsOneWidget);
    expect(find.text('В избранном: 0'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ListView>(find.byType(ListView)).semanticChildCount,
      8,
    );
  });
}
