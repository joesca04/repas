import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chuleta_flutter/main.dart';

void main() {
  testWidgets('La app arranca y muestra el menú', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    expect(find.text('Chuleta Flutter'), findsOneWidget);
  });
}
