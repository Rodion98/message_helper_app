import 'package:flutter/material.dart';
import 'package:message_helper_project/app.dart';
import 'package:message_helper_project/core/di/di_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDi();
  runApp(const MessageHelperApp());
}
