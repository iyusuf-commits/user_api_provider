import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  // State
  List<User> _allUsers = [];
  List<User> _filteredUsers = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isDataLoaded = false; // Flag caching (Latihan 5)
  String _searchQuery = '';

  // Getter
  List<User> get users => _filteredUsers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => _filteredUsers.isEmpty && !_isLoading && !hasError;
  bool get isDataLoaded => _isDataLoaded;
  String get searchQuery => _searchQuery;

  /// Memuat daftar user dari API dengan caching sederhana (Latihan 5).
  Future<void> fetchUsers({bool forceRefresh = false}) async {
    // Jika data sudah dimuat dan bukan forceRefresh, gunakan data dari cache
    if (_isDataLoaded && !forceRefresh) {
      if (kDebugMode) {
        print('[CACHE] Menggunakan data user yang sudah tersimpan.');
      }
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allUsers = await _apiService.getUsers();
      _isDataLoaded = true;
      _errorMessage = null;
      _applyFilter();
    } catch (e) {
      _errorMessage = e.toString();
      _allUsers = [];
      _filteredUsers = [];
      _isDataLoaded = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Filter daftar user secara real-time berdasarkan nama atau email (Latihan 2).
  void searchUsers(String query) {
    _searchQuery = query;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_searchQuery.trim().isEmpty) {
      _filteredUsers = List<User>.from(_allUsers);
    } else {
      final lowerQuery = _searchQuery.toLowerCase();
      _filteredUsers = _allUsers.where((user) {
        final matchName = user.name.toLowerCase().contains(lowerQuery);
        final matchEmail = user.email.toLowerCase().contains(lowerQuery);
        return matchName || matchEmail;
      }).toList();
    }
  }

  /// Force refresh data user dari API.
  Future<void> refresh() async {
    await fetchUsers(forceRefresh: true);
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}