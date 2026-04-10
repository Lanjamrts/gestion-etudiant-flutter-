import 'package:flutter/material.dart';
import '../models/enseignant.dart';

class DetailEnseignant extends StatelessWidget {
  final Enseignant enseignant;
  final VoidCallback onModifier;

  const DetailEnseignant({
    super.key,
    required this.enseignant,
    required this.onModifier,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(enseignant.nomComplet),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onModifier),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.orange.shade100,
              child: Text(
                enseignant.prenom[0] + enseignant.nom[0],
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange.shade800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _infoTile('Email', enseignant.email, Icons.email),
          _infoTile(
              'Téléphone',
              enseignant.telephone.isEmpty
                  ? 'Non renseigné'
                  : enseignant.telephone,
              Icons.phone),
          const SizedBox(height: 16),
          const Text('Matières enseignées',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          enseignant.matieres.isEmpty
              ? const Text('Aucune matière assignée',
                  style: TextStyle(color: Colors.grey))
              : Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: enseignant.matieres
                      .map((m) => Chip(
                            label: Text(m),
                            backgroundColor: Colors.orange.shade100,
                            labelStyle:
                                TextStyle(color: Colors.orange.shade800),
                          ))
                      .toList(),
                ),
        ],
      ),
    );
  }

  Widget _infoTile(String label, String valeur, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(valeur, style: const TextStyle(fontSize: 15)),
      ),
    );
  }
}
