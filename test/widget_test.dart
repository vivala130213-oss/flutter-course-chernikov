import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/hw/hw2/main.dart';

void main() {
  testWidgets('Каталог из восьми рыбок', (tester) async {
    await tester.pumpWidget(const CatalogApp());
    expect(find.text('Аквариумные рыбки'), findsOneWidget);
    expect(find.textContaining('Неон голубой'), findsOneWidget);
    expect(
      tester.widget<CatalogScreen>(find.byType(CatalogScreen)).items,
      hasLength(8),
    );
  });
}
