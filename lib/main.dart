
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/theme/app_theme.dart';
import 'core/services/notification_service.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.initialize();

  runApp(const SUDAApp());
}

class SUDAApp extends StatelessWidget {
  const SUDAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'S.U.D.A',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginPage(),
    );
  }
}


/*import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

runApp(const SUDAApp());
}

class SUDAApp extends StatelessWidget {
  const SUDAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'S.U.D.A',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginPage(),
    );
  }
}
*/
