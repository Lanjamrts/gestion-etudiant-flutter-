import 'package:flutter/material.dart';
import '../models/emploi_du_temps.dart';
import 'formulaire_cours.dart';

class EmploiDuTempsScreen extends StatefulWidget {
  const EmploiDuTempsScreen({super.key});

  @override
  State<EmploiDuTempsScreen> createState() => _EmploiDuTempsScreenState();
}

class _EmploiDuTempsScreenState extends State<EmploiDuTempsScreen> {
  String _classeSelectionnee = 'Terminale';
  final List<String> _classes = ['Terminale', 'Première', 'Seconde'];

  final List<Cours> _cours = [
    Cours(
      id: '1',
      matiere: 'Mathématiques',
      enseignantNom: 'Paul Andriamaro',
      salle: 'Salle A1',
      jour: 'Lundi',
      heureDebut: '08:00',
      heureFin: '09:00',
      classe: 'Terminale',
    ),
    Cours(
      id: '2',
      matiere: 'Français',
      enseignantNom: 'Hanta Rasoa',
      salle: 'Salle B2',
      jour: 'Lundi',
      heureDebut: '10:00',
      heureFin: '11:00',
      classe: 'Terminale',
    ),
    Cours(
      id: '3',
      matiere: 'Physique',
      enseignantNom: 'Paul Andriamaro',
      salle: 'Labo 1',
      jour: 'Mardi',
      heureDebut: '09:00',
      heureFin: '11:00',
      classe: 'Terminale',
    ),
    Cours(
      id: '4',
      matiere: 'Histoire',
      enseignantNom: 'Hanta Rasoa',
      salle: 'Salle B2',
      jour: 'Mercredi',
      heureDebut: '08:00',
      heureFin: '09:00',
      classe: 'Terminale',
    ),
  ];

  List<Cours> get _coursFiltres =>
      _cours.where((c) => c.classe == _classeSelectionnee).toList();

  Cours? _coursAt(String jour, String heure) {
    try {
      return _coursFiltres.firstWhere(
        (c) => c.jour == jour && c.heureDebut == heure,
      );
    } catch (_) {
      return null;
    }
  }

  bool _estContinuation(String jour, String heure, Cours cours) {
    final idxHeure = EmploiDuTemps.heures.indexOf(heure);
    if (idxHeure == 0) return false;
    final heurePrecedente = EmploiDuTemps.heures[idxHeure - 1];
    final coursPrecedent = _coursAt(jour, heurePrecedente);
    return coursPrecedent != null && coursPrecedent.id == cours.id;
  }

  Color _couleurMatiere(String matiere) {
    final couleurs = [
      Colors.indigo,
      Colors.teal,
      Colors.orange,
      Colors.purple,
      Colors.green,
      Colors.pink,
      Colors.cyan,
      Colors.amber,
    ];
    return couleurs[matiere.hashCode.abs() % couleurs.length];
  }

  void _ajouterOuModifier([Cours? cours]) async {
    final result = await Navigator.push<Cours>(
      context,
      MaterialPageRoute(
        builder: (_) => FormulaireCours(
          cours: cours,
          classeDefaut: _classeSelectionnee,
        ),
      ),
    );
    if (result != null) {
      setState(() {
        final index = _cours.indexWhere((c) => c.id == result.id);
        if (index >= 0) {
          _cours[index] = result;
        } else {
          _cours.add(result);
        }
      });
    }
  }

  void _supprimer(String id) {
    setState(() => _cours.removeWhere((c) => c.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cours supprimé')),
    );
  }

  void _afficherDetailCours(Cours cours) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _couleurMatiere(cours.matiere),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(cours.matiere,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.pop(context);
                    _ajouterOuModifier(cours);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    Navigator.pop(context);
                    _supprimer(cours.id);
                  },
                ),
              ],
            ),
            const Divider(),
            _detailRow(Icons.person, cours.enseignantNom),
            _detailRow(Icons.room, cours.salle),
            _detailRow(
                Icons.access_time, '${cours.heureDebut} — ${cours.heureFin}'),
            _detailRow(Icons.calendar_today, '${cours.jour} • ${cours.classe}'),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String texte) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 10),
          Text(texte, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emploi du temps'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: DropdownButton<String>(
              value: _classeSelectionnee,
              underline: const SizedBox(),
              items: _classes
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _classeSelectionnee = v!),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Table(
              defaultColumnWidth: const FixedColumnWidth(110),
              border: TableBorder.all(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              children: [
                // En-tête jours
                TableRow(
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .inversePrimary
                        .withOpacity(0.4),
                  ),
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text('Heure',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12),
                          textAlign: TextAlign.center),
                    ),
                    ...EmploiDuTemps.jours.map(
                      (j) => Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(j,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12),
                            textAlign: TextAlign.center),
                      ),
                    ),
                  ],
                ),
                // Lignes heures
                ...EmploiDuTemps.heures.map((heure) {
                  return TableRow(
                    children: [
                      // Colonne heure
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 4),
                        color: Colors.grey.shade50,
                        child: Text(
                          heure,
                          style:
                              const TextStyle(fontSize: 11, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // Colonnes jours
                      ...EmploiDuTemps.jours.map((jour) {
                        final cours = _coursAt(jour, heure);

                        if (cours != null &&
                            !_estContinuation(jour, heure, cours)) {
                          final couleur = _couleurMatiere(cours.matiere);
                          return GestureDetector(
                            onTap: () => _afficherDetailCours(cours),
                            child: Container(
                              margin: const EdgeInsets.all(2),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: couleur.withOpacity(0.15),
                                border:
                                    Border.all(color: couleur.withOpacity(0.5)),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cours.matiere,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: couleur.withOpacity(0.9),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    cours.salle,
                                    style: const TextStyle(
                                        fontSize: 9, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          );
                        } else if (cours != null) {
                          // Continuation d'un cours (case vide colorée)
                          final couleur = _couleurMatiere(cours.matiere);
                          return Container(
                            margin: const EdgeInsets.fromLTRB(2, 0, 2, 2),
                            decoration: BoxDecoration(
                              color: couleur.withOpacity(0.1),
                              border: Border(
                                left:
                                    BorderSide(color: couleur.withOpacity(0.5)),
                                right:
                                    BorderSide(color: couleur.withOpacity(0.5)),
                                bottom:
                                    BorderSide(color: couleur.withOpacity(0.5)),
                              ),
                            ),
                          );
                        } else {
                          return const SizedBox(height: 48);
                        }
                      }),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _ajouterOuModifier(),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter cours'),
      ),
    );
  }
}
