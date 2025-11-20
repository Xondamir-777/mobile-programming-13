import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'sign_up.dart';
import 'sign_in.dart';
import 'resetpassword.dart';
import 'Message.dart';
// void main() {
//   runApp(const MyApp());
// }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final String firstPage = '/';
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routes Demo',
      initialRoute: firstPage,
      routes: {
        '/': (context) => const RoutePickerPage(),
        '/SignUp': (context) => const SignUp(),
        '/SignIn': (context) => const LoginPage(),
        '/reset': (context) => const reset(),
        '/MessagePage': (context) => const MessagePage() ,
      },
    );
  }
}


class RoutePickerPage extends StatelessWidget {
  const RoutePickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/SignUp'),
              child: const Text('Sign Up'),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/SignIn'),
              child: const Text('Sign In'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/reset'),
              child: const Text('Reset Password'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/MessagePage', arguments: {'email': 'somebody@gmail.com'} ),
              child: const Text('Messages'),
            ),
          ],
        ),
      ),
    );
  }
}
