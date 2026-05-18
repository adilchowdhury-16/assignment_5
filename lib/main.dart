import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login.dart';
import 'todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://bsgejsshccfmdmameouf.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJzZ2Vqc3NoY2NmbWRtYW1lb3VmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzkxMDQ2OTksImV4cCI6MjA5NDY4MDY5OX0.U-1nKlfDOUSH6VWclh62suA9X1Iy39XagKiCM-yCtYg',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          final session = Supabase.instance.client.auth.currentSession;
          if (session != null) {
            return const TodoPage();
          }
          return const LoginPage();
        },
      ),
    );
  }
}
