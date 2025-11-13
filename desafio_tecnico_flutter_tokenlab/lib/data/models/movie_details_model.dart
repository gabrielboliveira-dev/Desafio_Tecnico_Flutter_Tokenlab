import '../../domain/entities/movie_details_entity.dart';

class MovieDetailsModel extends MovieDetailsEntity {
  MovieDetailsModel({
    required int id,
    required String title,
    required String posterPath,
    required String overview,
    required double voteAverage,
  }) : super(
         id: id,
         title: title,
         posterPath: posterPath,
         overview: overview,
         voteAverage: voteAverage,
       );

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      id: json['id'],
      title: json['title'] ?? 'Sem Título',
      posterPath: json['poster_path'] ?? '',
      overview: json['overview'] ?? 'Sem sinopse disponível.',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
