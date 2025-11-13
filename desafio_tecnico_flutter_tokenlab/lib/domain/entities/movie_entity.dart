class MovieEntity {
  final int id;
  final String title;
  final String posterPath;

  MovieEntity({
    required this.id,
    required this.title,
    required this.posterPath,
  });

  String get fullPosterUrl => 'https://image.tmdb.org/t/p/w500$posterPath';
}
