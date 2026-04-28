import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// controller
import 'controller/habito_controller.dart';

// view
import 'view/telainicial_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => HabitoController(),
      child: MaterialApp(home: TelaInicialPage()),
    ),
  );
}
