import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'academy_demo_auth_gate.dart';

const _supabaseUrl = String.fromEnvironment(
  'ALPHA_SUPABASE_URL',
  defaultValue: 'https://togrehxbcjixcxbhijbc.supabase.co',
);
const _supabasePublishableKey = String.fromEnvironment(
  'ALPHA_SUPABASE_PUBLISHABLE_KEY',
  defaultValue: 'sb_publishable_ryQKNuFeZOGq0c4Mp4nXvg_2pu6ntkR',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: _supabaseUrl,
    publishableKey: _supabasePublishableKey,
  );
  runApp(const BioTechAcademiaDemoApp());
}

class BioTechAcademiaDemoApp extends StatelessWidget {
  const BioTechAcademiaDemoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'BioTech Academia | Gestão',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0D0E11),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFFF5428),
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
      fontFamily: 'Roboto',
    ),
    home: const AcademyDemoAuthGate(),
  );
}
