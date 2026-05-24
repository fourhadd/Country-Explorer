// main.dart
import 'package:country_explorer/app/app.dart';
import 'package:country_explorer/core/di/injection_container.dart' as di;
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initDependencies();
  runApp(const CountryApp());
}
