import 'package:flutter/material.dart';
import 'package:present_student/features/logic/present_provider/PresentProvider.dart';
import 'package:present_student/features/screens/students/StudentPage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Presentprovider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Studentpage(),
      ),
    );
  }
}

