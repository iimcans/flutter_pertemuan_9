import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/todo_controllers.dart';
import 'views/home_page.dart';
import 'views/add_todo.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // opsional
      title: 'TO-DO Manager',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      initialRoute: '/',
      routes: {
        '/': (context) => const Homepage(),
        '/add': (context) => const AddTodoPage(),
      },
    );
  }
}