import 'package:flutter/material.dart';
import '../../models/university_model.dart';
import '../../data/repositories/university_repository.dart';

class UniversitySelectionViewModel extends ChangeNotifier {
  final UniversityRepository _repository = UniversityRepository();

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Stream<List<UniversityModel>> get universitiesStream {
    return _repository.getUniversitiesStream().map((list) {
      if (_searchQuery.isEmpty) return list;
      return list
          .where((uni) =>
              uni.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    });
  }

  void selectUniversity(BuildContext context, UniversityModel uni) {
    Navigator.pushNamed(
      context,
      '/chat',
      arguments: {
        'universityId': uni.id,
        'universityName': uni.name,
        'memberCount': uni.memberCount,
      },
    );
  }
}
