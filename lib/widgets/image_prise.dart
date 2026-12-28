import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({
    super.key,
    required this.onPhotoSelectionnee,
  });

  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _prendrePhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1200,
      );

      if (image == null || !mounted) return;

      final fichier = File(image.path);
      setState(() => _photoSelectionnee = fichier);
      widget.onPhotoSelectionnee(fichier);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible d’ouvrir la caméra : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_photoSelectionnee == null) {
      return Center(
        child: TextButton.icon(
          onPressed: _prendrePhoto,
          icon: const Icon(Icons.camera_alt),
          label: const Text('Prendre une photo'),
        ),
      );
    }

    return GestureDetector(
      onTap: _prendrePhoto,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          _photoSelectionnee!,
          height: 190,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
