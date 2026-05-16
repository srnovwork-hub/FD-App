import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class ShiftOpsApp extends StatelessWidget {
  const ShiftOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ShiftOps Brantford',
      debugShowCheckedModeBanner: false,
      theme: ShiftOpsTheme.light,
      darkTheme: ShiftOpsTheme.dark,
      routerConfig: appRouter,
    );
  }
}
