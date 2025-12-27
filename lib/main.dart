import 'package:flutter/material.dart';
import 'package:flutter_application_1/expense/bloc/expense_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import './expense/screens/expense_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExpenseBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Expense Spiltter',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomeScreen(),
      ),
    );
  }
}
