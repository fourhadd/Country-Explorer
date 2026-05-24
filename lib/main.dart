// main.dart
import 'package:country_explorer/app/app.dart';
import 'package:country_explorer/core/di/injection_container.dart' as di;
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await di.initDependencies();
  runApp(const CountryApp());
}
