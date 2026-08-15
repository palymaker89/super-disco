import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/app_constants.dart';
import '../models/popular_people.dart';

class PopularPeopleApi {
  final http.Client client;

  PopularPeopleApi({
    http.Client? client,
  }) : client = client ?? http.Client();

  Future<PopularPeopleResponse> getPopularPeople({
    int page = 1,
  }) async {
    if (AppConstants.tmdbApiKey.isEmpty) {
      throw const ApiException(
        'TMDB API key is missing. '
        'Run the app with --dart-define=TMDB_API_KEY=YOUR_KEY',
      );
    }

    final uri = Uri.parse(
      '${AppConstants.tmdbBaseUrl}/person/popular',
    ).replace(
      queryParameters: {
        'api_key': AppConstants.tmdbApiKey,
        'page': page.toString(),
      },
    );

    final response = await client
        .get(
          uri,
          headers: const {
            'Accept': 'application/json',
          },
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw ApiException(
        'TMDB returned HTTP ${response.statusCode}.',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is! Map<String, dynamic>) {
      throw const ApiException(
        'TMDB returned an invalid response.',
      );
    }

    return PopularPeopleResponse.fromJson(decoded);
  }

  void dispose() {
    client.close();
  }
}

class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}