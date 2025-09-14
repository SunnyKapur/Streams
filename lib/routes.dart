import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

class Routes {

  static Route? onGenrateRoute(RouteSettings settings) {
    switch(settings.name) {

      case HomeScreen.routeName: return CupertinoPageRoute(
        builder: (context) => const HomeScreen()
      );

      default: return null;
    }
  } 
}

// datatype func