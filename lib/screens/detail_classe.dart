import 'package:flutter/material.dart';
import '../models/classe.dart';

class DetailClasse extends StatelessWidget {
  final Classe classe;
  final VoidCallback onModifier;

  const DetailClasse({
    super.key,
    required this.classe,
    required this.onModifier,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(classe.nom),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onModifier),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Infos générales
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Informations générales',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const Divider(),
                  _ligne(Icons.class_, 'Niveau', classe.niveau),
                  _ligne(Icons.calendar_today, 'Année scolaire',
                      classe.anneeScolaire),
                  _ligne(Icons.people, 'Étudiants inscrits',
                      '${classe.nombreEtudiants}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Matières
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Matières',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      const Spacer(),
                      Text('${classe.matieres.length} matière(s)',
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                  const Divider(),
                  if (classe.matieres.isEmpty)
                    const Text('Aucune matière assignée',
                        style: TextStyle(color: Colors.grey))
                  else
                    ...classe.matieres.map(
                      (m) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.purple,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.nom,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500)),
                                  Text(
                                    '${m.enseignantNom} • ${m.heuresParSemaine}h/sem',
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ligne(IconData icon, String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 10),
          Text('$label : ',
              style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(valeur,
              style:
                  const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        ],
      ),
    );
  }
}
