import '../../models/university_model.dart';
import '../services/university_service.dart';

class UniversityRepository {
  final UniversityService _service = UniversityService();

  Stream<List<UniversityModel>> getUniversitiesStream() {
    return _service.getUniversitiesStream();
  }

  Future<void> addUniversity(String name) {
    return _service.addUniversity(name);
  }

  Future<void> deleteUniversity(String id) {
    return _service.deleteUniversity(id);
  }
}
