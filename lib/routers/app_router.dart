import 'package:flutter/material.dart';
import 'package:prueba_ejemplo/opcions/menu_opcions.dart';
import 'package:prueba_ejemplo/screens/details_screen.dart';
import 'package:prueba_ejemplo/screens/home_screen.dart';
import 'package:prueba_ejemplo/screens/splash_screen.dart';

class AppRouter {
  static List opcion = [
    MenuOpcions(route: "/", screen: SplashScreen()),
    MenuOpcions(route: "/home", screen: HomeScreen()),
    MenuOpcions(route: "/details", screen: DetailsScreen()),
  ];

  static final initialRouter = "/";
  static Map<String, WidgetBuilder> getRouters() {
    Map<String, WidgetBuilder> routers = {};
    for (final i in opcion) {
      routers[i.route] = (context) => i.screen;
    }
    return routers;
  }
}
