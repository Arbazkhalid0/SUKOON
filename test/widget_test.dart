import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/app/sukoon_app.dart';

void main() {
  testWidgets('SUKOON home renders', (tester) async {
    await tester.pumpWidget(const SukoonApp());
    expect(find.text('S U K O O N'), findsOneWidget);
    expect(find.text('Find your inner peace.'), findsOneWidget);
  });
}
