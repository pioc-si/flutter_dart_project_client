import 'package:client/app/ui/main_app_builder.dart';
import 'package:client/app/ui/main_app_runner.dart';
import 'package:client/app/di/init_di.dart';
import 'package:flutter/material.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  const env = String.fromEnvironment("env", defaultValue: "prod");
  initDi(env);
  const runner = MainAppRunner(env);
  final builder = MainAppBuilder();
  runner.run(builder);
}


