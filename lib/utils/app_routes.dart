import 'package:flutter/material.dart';
import '../screens/netflix_home_page.dart';
import '../screens/register_screen.dart';
import '../screens/movie_details_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String register = '/register';
  static const String movieDetails = '/movie-details';

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const NetflixHomePage(),
      register: (context) => const RegisterScreen(),
      movieDetails: (context) => const MovieDetailsScreen(),
    };
  }

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (context) => const NetflixHomePage());
      case register:
        final email = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => RegisterScreen(email: email),
        );
      case movieDetails:
        final movie = settings.arguments;
        return MaterialPageRoute(
          builder: (context) => MovieDetailsScreen(movie: movie),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('Página no encontrada'),
            ),
          ),
        );
    }
  }
}