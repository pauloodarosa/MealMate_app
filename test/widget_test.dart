import 'package:flutter_test/flutter_test.dart';
import 'package:mealmate_app/app/app.dart';

void main() {
  testWidgets('MealMate app loads home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MealMateApp());
    await tester.pumpAndSettle();

    expect(find.text('MealMate'), findsOneWidget);
    expect(find.text('Come mejor gastando menos'), findsOneWidget);
    expect(find.text('Crear mi menú semanal'), findsOneWidget);
  });
}
