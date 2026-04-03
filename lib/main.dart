import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('appBox');
  
  runApp (MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData( 
        fontFamily: 'Montserrat',      
        colorScheme: ColorScheme.fromSeed(seedColor: AppColorsLight.primaryForeground),
      ),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: Scaffold(       
        body: Center(
          child: SplashScreen(),
        ),
      ),
    );
  }
}

