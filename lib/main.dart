import 'package:flutter/material.dart';
import 'package:prueba_ejemplo/routers/app_router.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.initialRouter,
      routes: AppRouter.getRouters()
    );
  }
}
