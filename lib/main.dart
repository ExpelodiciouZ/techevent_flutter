
import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'features/posts/posts_dependencies.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dependencies = await PostsDependencies.create();

  runApp(
    TechEventApp(dependencies: dependencies),
  );
}

class TechEventApp extends StatelessWidget {
  final PostsDependencies dependencies;

  const TechEventApp({
    super.key,
    required this.dependencies,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechEvent Indonesia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        dependencies: dependencies,
      ),
    );
  }
}
