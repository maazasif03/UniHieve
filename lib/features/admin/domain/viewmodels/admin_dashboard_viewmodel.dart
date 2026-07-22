import 'package:flutter/material.dart';
import '../../../university/models/university_model.dart';
import '../../../university/data/repositories/university_repository.dart';

class AdminDashboardViewModel extends ChangeNotifier {
  final UniversityRepository _repository = UniversityRepository();

  Stream<List<UniversityModel>> get universitiesStream => _repository.getUniversitiesStream();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> addUniversity(String name) async {
    if (name.isEmpty) return;
    _isLoading = true;
    notifyListeners();
    try {
      await _repository.addUniversity(name);
    } catch (e) {
      debugPrint("Error adding university: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteUniversity(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _repository.deleteUniversity(id);
    } catch (e) {
      debugPrint("Error deleting university: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
