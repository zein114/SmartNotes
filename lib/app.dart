import 'package:flutter/material.dart';
import 'package:smart_note_app/screens/home.dart';

class SmartNoteApp extends StatelessWidget {
  const SmartNoteApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Notes',
      theme: ThemeData(
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}
