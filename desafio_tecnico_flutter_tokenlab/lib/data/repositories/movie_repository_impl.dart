// lib/data/repositories/movie_repository_impl.dart

import '../../domain/entities/movie_details_entity.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_api_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieApiDataSource dataSource;

  MovieRepositoryImpl({required this.dataSource});

  @override
  Future<List<MovieEntity>> getPopularMovies() async {
    try {
      final models = await dataSource.getPopularMovies();
      return models; // Retorna como Entities
    } on ServerException catch (e) {
      throw Exception(e.message);
    }
  }

  @override
  Future<MovieDetailsEntity> getMovieDetails(int id) async {
    try {
      final model = await dataSource.getMovieDetails(id);
      return model; // Retorna como Entity
    } on ServerException catch (e) {
      throw Exception(e.message);
    }
  }
}
