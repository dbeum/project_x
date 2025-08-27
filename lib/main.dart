import 'package:flutter/material.dart';
import 'package:project_x/onboarding.dart';
import 'package:project_x/welcome.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,

        primarySwatch: Colors.green,
        textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.black)),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,

        primarySwatch: Colors.green,
        textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.white)),
      ),
      themeMode: ThemeMode.system,
      home: Welcome(),
      debugShowCheckedModeBanner: false,
    );
  }
}
