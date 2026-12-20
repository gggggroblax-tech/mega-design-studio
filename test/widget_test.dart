import 'package:flutter_test/flutter_test.dart';
import 'package:mega_design_studio/main.dart';

void main() {
  testWidgets('home screen shows the studio and registered tools', (tester) async {
    await tester.pumpWidget(const MegaDesignStudio());
    expect(find.text('Mega Design Studio'), findsOneWidget);
    expect(find.text('Your creative\nworkbench.'), findsOneWidget);
    expect(find.text('HEX color inspector'), findsOneWidget);
  });
}
