import 'package:flutter/material.dart';
import 'package:practica_lector_qr/widget/pagina1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Pagina1());
  }
}
