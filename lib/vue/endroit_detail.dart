import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  const EndroitDetail({
    super.key,
    required this.endroit,
  });

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(endroit.nom)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.file(
            endroit.image,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  endroit.nom,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                if (endroit.adresse != null) ...[
                  const SizedBox(height: 8),
                  Text(endroit.adresse!),
                ],
              ],
            ),
          ),
          if (endroit.aLocalisation)
            Expanded(
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(endroit.latitude!, endroit.longitude!),
                  zoom: 15,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId(endroit.id),
                    position: LatLng(endroit.latitude!, endroit.longitude!),
                    infoWindow: InfoWindow(title: endroit.nom),
                  ),
                },
              ),
            )
          else
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Aucune localisation enregistrée pour cet endroit.'),
            ),
        ],
      ),
    );
  }
}
