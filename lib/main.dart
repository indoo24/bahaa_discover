import 'package:flutter/material.dart';
import 'app.dart';
import 'injection_container.dart' as di;

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await di.init();
  
  // Run the app
  runApp(const BahaaDiscoverApp());
}
