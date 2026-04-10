import 'package:flutter/material.dart';
import '../models/enseignant.dart';
import '../widgets/enseignant_card.dart';
import 'formulaire_enseignant.dart';
import 'detail_enseignant.dart';

class ListeEnseignants extends StatefulWidget {
  const ListeEnseignants({super.key});

  @override
  State<ListeEnseignants> createState() => _ListeEnseignantsState();
}

class _ListeEnseignantsState extends State<ListeEnseignants> {
  final List<Enseignant> _enseignants = [
    Enseignant(
      id: '1',
      nom: 'Andriamaro',
      prenom: 'Paul',
      email: 'paul.andriamaro@ecole.com',
      telephone: '034 23 120 00',
      matieres: ['Mathématiques', 'MEAN'],
    ),
    Enseignant(
      id: '2',
      nom: 'Rasoa',
      prenom: 'Hanta',
      email: 'hanta.rasoa@ecole.com',
      telephone: '033 35 960 25',
      matieres: ['Français', 'Jeux video'],
    ),
  ];

  String _recherche = '';

  List<Enseignant> get _filtres => _enseignants
      .where((e) =>
          e.nom.toLowerCase().contains(_recherche.toLowerCase()) ||
          e.prenom.toLowerCase().contains(_recherche.toLowerCase()) ||
          e.matieres
              .any((m) => m.toLowerCase().contains(_recherche.toLowerCase())))
      .toList();

  void _supprimer(String id) {
    setState(() => _enseignants.removeWhere((e) => e.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Enseignant supprimé')),
    );
  }

  void _ajouterOuModifier([Enseignant? enseignant]) async {
    final result = await Navigator.push<Enseignant>(
      context,
      MaterialPageRoute(
        builder: (_) => FormulaireEnseignant(enseignant: enseignant),
      ),
    );
    if (result != null) {
      setState(() {
        final index = _enseignants.indexWhere((e) => e.id == result.id);
        if (index >= 0) {
          _enseignants[index] = result;
        } else {
          _enseignants.add(result);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enseignants'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher par nom ou matière...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
              onChanged: (v) => setState(() => _recherche = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  '${_filtres.length} enseignant(s)',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filtres.isEmpty
                ? const Center(child: Text('Aucun enseignant trouvé'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filtres.length,
                    itemBuilder: (_, i) {
                      final e = _filtres[i];
                      return EnseignantCard(
                        enseignant: e,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailEnseignant(
                              enseignant: e,
                              onModifier: () => _ajouterOuModifier(e),
                            ),
                          ),
                        ),
                        onModifier: () => _ajouterOuModifier(e),
                        onSupprimer: () => _supprimer(e.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _ajouterOuModifier(),
        icon: const Icon(Icons.person_add),
        label: const Text('Ajouter'),
      ),
    );
  }
}
