# Activité n°2 — Gestion d'endroits favoris

Application Flutter du TP : caméra, Riverpod v2 (`NotifierProvider`), géolocalisation et Google Maps.

## Fonctionnalités
- Ajouter un endroit avec un nom et une photo prise avec la caméra.
- Récupérer la position GPS et convertir les coordonnées en adresse lisible.
- Afficher une mini-carte lors de l'ajout.
- Afficher la liste des endroits et consulter leur détail.
- Gérer la liste avec Riverpod v2.

## Important : pas de SQLite
Ce TP ne contient aucune base de données. Les endroits sont conservés uniquement dans l'état en mémoire de Riverpod. Ils disparaissent lorsque l'application est arrêtée.

## Installation
Dans le dossier du projet :

```bash
flutter pub get
```

Pour créer un projet Flutter vierge puis remplacer ses fichiers par ceux de cette archive, vous pouvez aussi lancer :

```bash
flutter create gestion_endroits_favoris
```

Puis copier `lib/` et `pubspec.yaml` dans le projet créé.

## Configuration Google Maps (Android)
1. Créer une clé API dans Google Cloud Console.
2. Activer `Maps SDK for Android`.
3. Ouvrir `android/app/src/main/AndroidManifest.xml`.
4. Ajouter les permissions suivantes directement sous la balise `<manifest>` :

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

5. Ajouter cette métadonnée à l'intérieur de `<application>` :

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="VOTRE_CLE_API_ICI" />
```

6. Exécuter :

```bash
flutter clean
flutter pub get
flutter run
```

## Arborescence
```text
lib/
├── main.dart
├── modele/
│   └── endroit.dart
├── providers/
│   └── endroits_provider.dart
├── vue/
│   ├── ajout_endroit.dart
│   ├── endroit_detail.dart
│   └── endroits_interface.dart
└── widgets/
    ├── endroits_list.dart
    ├── image_prise.dart
    └── localisation_prise.dart
```

## Notes
- La caméra nécessite un appareil ou un émulateur compatible.
- La localisation nécessite l'activation du GPS et l'autorisation de l'utilisateur.
- Sur un émulateur, définir une position simulée dans ses contrôles de localisation.
- Le code est fourni comme base complète du TP ; tester les permissions et la configuration Google Maps sur l'environnement ciblé.
