import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constantes/api_constants.dart';
import '../models/movie_details_model.dart';
import '../models/movie_model.dart';

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

abstract class MovieApiDataSource {
  Future<List<MovieModel>> getPopularMovies();
  Future<MovieDetailsModel> getMovieDetails(int id);
}

class MovieApiDataSourceImpl implements MovieApiDataSource {
  final http.Client client;

  MovieApiDataSourceImpl({required this.client});

  @override
  Future<List<MovieModel>> getPopularMovies() async {
    final uri = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.popularMovies}?api_key=${ApiConstants.apiKey}&language=pt-BR',
    );

    final response = await client.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonMap = json.decode(response.body);

      final List results = jsonMap['results'];

      return results.map((json) => MovieModel.fromJson(json)).toList();
    } else {
      throw ServerException(
        'Erro ao buscar filmes populares: ${response.statusCode}',
      );
    }
  }

  @override
  Future<MovieDetailsModel> getMovieDetails(int id) async {
    final uri = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.movieDetails}/$id?api_key=${ApiConstants.apiKey}&language=pt-BR',
    );

    final response = await client.get(uri);

    if (response.statusCode == 200) {
      final jsonMap = json.decode(response.body);
      return MovieDetailsModel.fromJson(jsonMap);
    } else {
      throw ServerException(
        'Erro ao buscar detalhes do filme: ${response.statusCode}',
      );
    }
  }
}
