import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../widgets/etudiant_card.dart';
import 'formulaire_etudiant.dart';
import 'detail_etudiant.dart';

class ListeEtudiants extends StatefulWidget {
  const ListeEtudiants({super.key});

  @override
  State<ListeEtudiants> createState() => _ListeEtudiantsState();
}

class _ListeEtudiantsState extends State<ListeEtudiants> {
  final List<Etudiant> _etudiants = [
    Etudiant(
      id: '1',
      nom: 'Rakoto',
      prenom: 'Jean',
      email: 'jean.rakoto@email.com',
      filiere: 'Informatique',
    ),
    Etudiant(
      id: '2',
      nom: 'Rabe',
      prenom: 'Marie',
      email: 'marie.rabe@email.com',
      filiere: 'Gestion',
    ),
  ];

  String _recherche = '';

  List<Etudiant> get _etudiantsFiltres => _etudiants
      .where((e) =>
          e.nom.toLowerCase().contains(_recherche.toLowerCase()) ||
          e.prenom.toLowerCase().contains(_recherche.toLowerCase()) ||
          e.filiere.toLowerCase().contains(_recherche.toLowerCase()))
      .toList();

  void _supprimerEtudiant(String id) {
    setState(() => _etudiants.removeWhere((e) => e.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Étudiant supprimé')),
    );
  }

  void _ajouterOuModifier([Etudiant? etudiant]) async {
    final result = await Navigator.push<Etudiant>(
      context,
      MaterialPageRoute(
        builder: (_) => FormulaireEtudiant(etudiant: etudiant),
      ),
    );
    if (result != null) {
      setState(() {
        final index = _etudiants.indexWhere((e) => e.id == result.id);
        if (index >= 0) {
          _etudiants[index] = result;
        } else {
          _etudiants.add(result);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion Étudiants'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher par nom, prénom ou filière...',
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
                  '${_etudiantsFiltres.length} étudiant(s)',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _etudiantsFiltres.isEmpty
                ? const Center(child: Text('Aucun étudiant trouvé'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _etudiantsFiltres.length,
                    itemBuilder: (_, i) {
                      final e = _etudiantsFiltres[i];
                      return EtudiantCard(
                        etudiant: e,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailEtudiant(
                              etudiant: e,
                              onModifier: () => _ajouterOuModifier(e),
                            ),
                          ),
                        ),
                        onModifier: () => _ajouterOuModifier(e),
                        onSupprimer: () => _supprimerEtudiant(e.id),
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
