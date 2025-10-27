import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router.dart';

void main() => runApp(const ProviderScope(child: App()));

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false, // 👈 DEBUG lentini gizlə
      title: 'Portfolio Mobile',
      theme: ThemeData(useMaterial3: true),
      routerConfig: router,
    );
  }
}



