import 'dart:io';

import 'package:flutter/material.dart';

import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({
    super.key,
    required this.endroits,
  });

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_on_outlined, size: 54, color: Colors.grey),
            SizedBox(height: 12),
            Text('Aucun endroit ajouté pour le moment.'),
            Text('Appuyez sur + pour en ajouter un.'),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];

        return ListTile(
          leading: CircleAvatar(
            backgroundImage: FileImage(File(endroit.image.path)),
          ),
          title: Text(endroit.nom),
          subtitle: endroit.adresse == null ? null : Text(endroit.adresse!),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
