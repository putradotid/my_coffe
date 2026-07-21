import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Shop',
      home: Scaffold(
        body: Center(
          child: Text('Coffee Shop'),
        ),
      ),
    );
  }
}