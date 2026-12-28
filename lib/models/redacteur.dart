import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  final String id;
  final String nom;
  final String discipline;

  const Redacteur({
    required this.id,
    required this.nom,
    required this.discipline,
  });

  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();
    final data = rawData is Map<String, dynamic>
        ? rawData
        : <String, dynamic>{};

    return Redacteur(
      id: doc.id,
      nom: (data['nom'] as String?) ?? '',
      discipline: (data['discipline'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'discipline': discipline,
    };
  }
}
