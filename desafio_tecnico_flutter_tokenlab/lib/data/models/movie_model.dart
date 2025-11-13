import '../../domain/entities/movie_entity.dart';

class MovieModel extends MovieEntity {
  MovieModel({
    required int id,
    required String title,
    required String posterPath,
  }) : super(id: id, title: title, posterPath: posterPath);

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'] ?? 'Sem Título',
      posterPath: json['poster_path'] ?? '',
    );
  }
}
