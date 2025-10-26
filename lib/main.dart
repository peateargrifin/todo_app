import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'pages/todo_page.dart';

Future<void> main() async {

  await Hive.initFlutter();
  
  await Hive.openBox('dibba');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
        home: todo_page(),
        theme: ThemeData(primarySwatch: Colors.yellow),
      color: Colors.amber,
    );
  }
}
