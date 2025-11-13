import 'package:flutter/material.dart';
import '../../domain/entities/movie_details_entity.dart';
import '../../domain/repositories/movie_repository.dart';

enum DetailsViewState { initial, loading, success, error }

class MovieDetailsProvider extends ChangeNotifier {
  final MovieRepository repository;

  MovieDetailsProvider({required this.repository});

  DetailsViewState _state = DetailsViewState.initial;
  MovieDetailsEntity? _movieDetails;
  String _errorMessage = '';

  DetailsViewState get state => _state;
  MovieDetailsEntity? get movieDetails => _movieDetails;
  String get errorMessage => _errorMessage;

  Future<void> fetchMovieDetails(int id) async {
    _state = DetailsViewState.loading;
    _movieDetails = null;
    notifyListeners();

    try {
      _movieDetails = await repository.getMovieDetails(id);
      _state = DetailsViewState.success;
    } catch (e) {
      _state = DetailsViewState.error;
      _errorMessage = 'Erro ao carregar detalhes: ${e.toString()}';
    }

    notifyListeners();
  }
}
