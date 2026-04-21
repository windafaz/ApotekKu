import 'package:flutter/material.dart';
import '../models/obat.dart';
import '../services/api_service.dart';

class ObatProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Obat> _obatList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Obat> get obatList => _obatList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchObat() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _obatList = await _apiService.getObat();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteObat(int id) async {
    await _apiService.deleteObat(id);
    await fetchObat();
  }

  Future<void> createObat(Obat obat) async {
    await _apiService.createObat(obat);
    await fetchObat();
  }

  Future<void> updateObat(int id, Obat obat) async {
    await _apiService.updateObat(id, obat);
    await fetchObat();
  }
}