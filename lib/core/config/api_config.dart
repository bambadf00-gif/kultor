import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static const String baseUrlApi = 'https://api.themoviedb.org/3/';

  static String get apiKey => dotenv.env['TMDB_API_KEY'] ?? '';

  static String get readAccessToken => dotenv.env['TMDB_READ_ACCESS_TOKEN'] ?? '';
}
