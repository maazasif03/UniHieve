import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/university_model.dart';

class UniversityService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<UniversityModel>> getUniversitiesStream() {
    return _firestore.collection('universities').orderBy('createdAt', descending: true).snapshots().map(
      (snapshot) => snapshot.docs.map((doc) => UniversityModel.fromFirestore(doc)).toList(),
    );
  }

  Future<void> addUniversity(String name) async {
    final newUni = UniversityModel(
      id: '', // Firestore assigns ID
      name: name,
      createdAt: DateTime.now(),
    );
    await _firestore.collection('universities').add(newUni.toFirestore());
  }

  Future<void> deleteUniversity(String id) async {
    await _firestore.collection('universities').doc(id).delete();
  }
}
