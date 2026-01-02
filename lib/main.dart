import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:nxl_task/contollers/login_controller.dart';
import 'package:nxl_task/contollers/register_controller.dart';
import 'package:nxl_task/firebase_options.dart';
import 'package:nxl_task/view/login_screen/login_screen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => LoginController(),
        ),
        ChangeNotifierProvider(
          create: (context) => RegisterController(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
