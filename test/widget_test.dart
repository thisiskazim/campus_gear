import 'package:flutter_test/flutter_test.dart';

import 'package:campus_gear/main.dart';

void main() {
  testWidgets('CampusGear katalog ekranı açılır', (tester) async {
    await tester.pumpWidget(const CampusGearApp());

    expect(find.text('CampusGear'), findsOneWidget);
    expect(find.text('Ekipmanları Keşfet'), findsOneWidget);
    expect(find.text('8 ekipman'), findsOneWidget);
  });
}
