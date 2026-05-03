import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: Text("Welcome Home 🎉", style: TextStyle(fontSize: 25)),
      ),
    );
  }
}
