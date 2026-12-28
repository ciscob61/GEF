import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

class EndroitsNotifier extends Notifier<List<Endroit>> {
  @override
  List<Endroit> build() {
    // État initial : aucun endroit enregistré.
    return [];
  }

  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    // L'endroit le plus récent apparaît en première position.
    state = [nouvelEndroit, ...state];
  }

  void supprimerEndroit(String id) {
    state = state.where((endroit) => endroit.id != id).toList();
  }
}

final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);
