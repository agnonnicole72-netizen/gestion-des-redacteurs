# Activité n°3 — Gestion des Rédacteurs (Magazine Infos)

Application mobile **Flutter** connectée à **Firebase (Cloud Firestore)** suivant une architecture **MVC (Modèle–Vue–Contrôleur)** pour gérer les rédacteurs du magazine numérique *Magazine Infos* en temps réel.

- **Auteur :** AGNON Adoukè Nicole
- **Vidéo de démonstration (Google Drive) :** [Cliquez ici pour voir la vidéo de démonstration] https://drive.google.com/file/d/1hBaspy0uejaUtC4OsYW5s0ThOck_8s9o/view?usp=drivesdk 

---

## 1. Objectif de l’application

Développer une application mobile fonctionnelle permettant d’effectuer l’ensemble des opérations **CRUD** (Create, Read, Update, Delete) sur une collection de rédacteurs hébergée dans le cloud via **Cloud Firestore**, sans stockage local, avec mise à jour instantanée de l’interface.

## 3. Architecture MVC du projet

L’arborescence de `lib/` sépare strictement les données, la logique métier et l’interface utilisateur :

```text
lib/
├── main.dart                          # Initialisation Firebase et lancement de l'app
├── models/
│   └── redacteur.dart                 # Modèle Redacteur (fromFirestore, toMap)
├── controllers/
│   └── redacteur_controller.dart      # Logique Firestore (stream et méthodes CRUD)
├── views/
│   ├── page_accueil.dart              # Vitrine Magazine Infos + Drawer de navigation
│   ├── ajout_redacteur_page.dart      # Formulaire d'ajout avec validation
│   ├── redacteur_info_page.dart       # Liste en temps réel via StreamBuilder
│   ├── modifier_redacteur_page.dart   # Formulaire de modification
│   └── supprimer_redacteur_page.dart  # Page de confirmation de suppression
└── widgets/
    ├── section_titre.dart
    ├── section_texte.dart
    ├── section_icone.dart
    └── section_service.dart

## Difficultés rencontrées et solutions appliquées

- **Erreur Firebase au démarrage (`Failed to load FirebaseOptions from resource`) :**  
  Malgré la présence de `google-services.json` dans `android/app/` avec le bon `package_name` (`com.example.gestion_redacteurs`), l’application plantait à l’initialisation. Le plugin `com.google.gms.google-services` était déclaré avec `apply false` dans `android/app/build.gradle.kts`, ce qui empêchait la génération des ressources Firebase.  
  *Solution :* activation effective du plugin dans `android/app/build.gradle.kts` (sans `apply false` ni version), puis `flutter clean`, `flutter pub get` et relance.


