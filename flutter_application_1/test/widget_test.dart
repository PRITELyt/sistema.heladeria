import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('MISKY ROLLY'), findsOneWidget);
    expect(find.text('INGRESAR'), findsOneWidget);
  });
}
