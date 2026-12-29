import 'package:flutter/material.dart';

import 'routes.dart';

class LittleExplorerApp extends StatelessWidget {
  const LittleExplorerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Little Explorer',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff8acb88)),
      useMaterial3: true,
    ),
    initialRoute: '/',
    onGenerateRoute: AppRoutes.onGenerate,
  );
}
