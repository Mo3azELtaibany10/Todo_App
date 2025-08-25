import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_app/bloc_observer/bloc_observer.dart';
import 'layout/home_layout.dart';
import 'models/counter/counter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // هنا Sqflite هيشتغل لوحده على Android
  String path = await getDatabasesPath();
  print("Database path: $path");

  Bloc.observer = MyBlocObserver();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeLayout(),
    );
  }
}
