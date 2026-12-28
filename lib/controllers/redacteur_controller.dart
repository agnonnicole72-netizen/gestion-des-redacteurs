import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  RedacteurController({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference get _collection => _firestore.collection('redacteurs');

  Stream<QuerySnapshot> get redacteursStream =>
      _collection.orderBy('nom').snapshots();

  Future<void> ajouterRedacteur(String nom, String discipline) async {
    try {
      await _collection.add({
        'nom': nom.trim(),
        'discipline': discipline.trim(),
      });
    } on FirebaseException {
      rethrow;
    }
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String discipline,
  ) async {
    try {
      await _collection.doc(id).update({
        'nom': nom.trim(),
        'discipline': discipline.trim(),
      });
    } on FirebaseException {
      rethrow;
    }
  }

  Future<void> supprimerRedacteur(String id) async {
    try {
      await _collection.doc(id).delete();
    } on FirebaseException {
      rethrow;
    }
  }
}
