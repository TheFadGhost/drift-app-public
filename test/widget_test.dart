import 'package:drift/main.dart';
import 'package:drift/services/audio_mixer.dart';
import 'package:drift/services/purchase_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('renders the Drift sound library', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AudioMixer()),
          ChangeNotifierProvider(create: (_) => PurchaseService()),
        ],
        child: const DriftApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Drift'), findsOneWidget);
    expect(find.text('Sounds'), findsOneWidget);
    expect(find.text('Tap to layer your perfect mix'), findsOneWidget);
  });
}
