import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'design/theme.dart';
import 'services/audio_mixer.dart';
import 'services/purchase_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final purchaseService = PurchaseService();
  await purchaseService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AudioMixer()),
        ChangeNotifierProvider.value(value: purchaseService),
      ],
      child: const DriftApp(),
    ),
  );
}

class DriftApp extends StatelessWidget {
  const DriftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drift',
      debugShowCheckedModeBanner: false,
      theme: DriftTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
