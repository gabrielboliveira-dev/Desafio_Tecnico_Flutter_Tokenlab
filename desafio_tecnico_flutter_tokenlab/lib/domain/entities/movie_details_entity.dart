class MovieDetailsEntity {
  final int id;
  final String title;
  final String posterPath;
  final String overview;
  final double voteAverage;

  MovieDetailsEntity({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.voteAverage,
  });

  String get fullPosterUrl => 'https://image.tmdb.org/t/p/w500$posterPath';
}
