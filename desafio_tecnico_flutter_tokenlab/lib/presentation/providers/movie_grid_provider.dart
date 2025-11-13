import 'package:flutter/material.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';

enum ViewState { initial, loading, success, error }

class MovieGridProvider extends ChangeNotifier {
  final MovieRepository repository;

  MovieGridProvider({required this.repository});

  ViewState _state = ViewState.initial;
  List<MovieEntity> _movies = [];
  String _errorMessage = '';

  ViewState get state => _state;
  List<MovieEntity> get movies => _movies;
  String get errorMessage => _errorMessage;

  Future<void> fetchPopularMovies() async {
    if (_movies.isNotEmpty) return;

    _state = ViewState.loading;
    notifyListeners();

    try {
      _movies = await repository.getPopularMovies();
      _state = ViewState.success;
    } catch (e) {
      _state = ViewState.error;
      _errorMessage = 'Erro ao carregar filmes: ${e.toString()}';
    }

    notifyListeners();
  }
}
