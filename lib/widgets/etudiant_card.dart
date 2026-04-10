import 'package:flutter/material.dart';
import '../models/etudiant.dart';

class EtudiantCard extends StatelessWidget {
  final Etudiant etudiant;
  final VoidCallback onTap;
  final VoidCallback onModifier;
  final VoidCallback onSupprimer;

  const EtudiantCard({
    super.key,
    required this.etudiant,
    required this.onTap,
    required this.onModifier,
    required this.onSupprimer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Text(
            etudiant.prenom[0] + etudiant.nom[0],
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text('${etudiant.prenom} ${etudiant.nom}',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(etudiant.filiere),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (etudiant.moyenne > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: etudiant.moyenne >= 10
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  etudiant.moyenne.toStringAsFixed(1),
                  style: TextStyle(
                    color: etudiant.moyenne >= 10
                        ? Colors.green.shade800
                        : Colors.red.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            IconButton(icon: const Icon(Icons.edit), onPressed: onModifier),
            IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onSupprimer),
          ],
        ),
      ),
    );
  }
}
