import 'package:flutter/material.dart';

import 'academy_demo_dashboard.dart';

void main() => runApp(const BioTechAcademiaDemoApp());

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
    home: const AcademyDemoDashboard(),
  );
}
