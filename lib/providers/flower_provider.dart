import 'package:flutter/material.dart';
import '../models/flower.dart';
import '../services/api_service.dart';
import '../services/database_helper.dart';

class FlowerProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<Flower> _flowers = [];
  List<Flower> _favorites = [];
  List<Flower> _myFlowers = [];
  List<Flower> _filteredFlowers = [];

  bool _isLoading = false;
  String _errorMessage = '';
  String _selectedCategory = 'All';

  // Getters
  List<Flower> get flowers => _flowers;
  List<Flower> get favorites => _favorites;
  List<Flower> get myFlowers => _myFlowers;
  List<Flower> get filteredFlowers =>
      _filteredFlowers.isEmpty ? _flowers : _filteredFlowers;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final cats = _flowers.map((f) => f.category).toSet().toList();
    cats.insert(0, 'All');
    return cats;
  }

  // Load flowers from API
  Future<void> loadFlowers() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _flowers = await _apiService.fetchFlowers();
      _filteredFlowers = _flowers;
      await _syncFavoritesStatus();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load favorites from database
  Future<void> loadFavorites() async {
    try {
      _favorites = await _dbHelper.getFavorites();
      await _syncFavoritesStatus();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal memuat favorit: $e';
      notifyListeners();
    }
  }

  // Sync favorite status between API data and database
  Future<void> _syncFavoritesStatus() async {
    for (var flower in _flowers) {
      flower.isFavorite = await _dbHelper.isFavorite(flower.id!);
    }
  }

  // Toggle favorite
  Future<void> toggleFavorite(Flower flower) async {
    try {
      if (flower.isFavorite) {
        await _dbHelper.removeFavorite(flower.id!);
        flower.isFavorite = false;
        _favorites.removeWhere((f) => f.id == flower.id);
      } else {
        await _dbHelper.addFavorite(flower);
        flower.isFavorite = true;
        _favorites.add(flower);
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal mengubah favorit: $e';
      notifyListeners();
    }
  }

  // Filter by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category == 'All') {
      _filteredFlowers = _flowers;
    } else {
      _filteredFlowers =
          _flowers.where((f) => f.category == category).toList();
    }
    notifyListeners();
  }

  // Search flowers
  void searchFlowers(String query) {
    if (query.isEmpty) {
      _filteredFlowers = _flowers;
    } else {
      _filteredFlowers = _flowers
          .where((f) =>
      f.name.toLowerCase().contains(query.toLowerCase()) ||
          f.scientificName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // My Flowers CRUD
  Future<void> loadMyFlowers() async {
    try {
      _myFlowers = await _dbHelper.getMyFlowers();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal memuat koleksi: $e';
      notifyListeners();
    }
  }

  Future<void> addMyFlower(Flower flower) async {
    try {
      final id = await _dbHelper.addMyFlower(flower);
      _myFlowers.add(flower.copyWith(id: id));
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal menambah bunga: $e';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateMyFlower(Flower flower) async {
    try {
      await _dbHelper.updateMyFlower(flower);
      final index = _myFlowers.indexWhere((f) => f.id == flower.id);
      if (index != -1) {
        _myFlowers[index] = flower;
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal mengupdate bunga: $e';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteMyFlower(int id) async {
    try {
      await _dbHelper.deleteMyFlower(id);
      _myFlowers.removeWhere((f) => f.id == id);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal menghapus bunga: $e';
      notifyListeners();
      rethrow;
    }
  }
}