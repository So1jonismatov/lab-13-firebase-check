import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'firebase_options.dart'; // 1.

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // 2.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 64),
              const SizedBox(height: 12),
              const Text('Firebase connected', style: TextStyle(fontSize: 22)),
              const SizedBox(height: 8),
              Text('project: ${Firebase.app().options.projectId}'),
            ],
          ),
        ),
      ),
    ),
  );
}
