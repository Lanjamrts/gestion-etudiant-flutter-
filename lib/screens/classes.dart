import 'package:flutter/material.dart';
import '../models/classe.dart';
import 'formulaire_classe.dart';
import 'detail_classe.dart';

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({super.key});

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Classe> _classes = [
    Classe(
      id: '1',
      nom: 'Terminale A',
      niveau: 'Terminale',
      anneeScolaire: '2025-2026',
      etudiantIds: ['1', '2'],
      matieres: [
        Matiere(
          id: 'm1',
          nom: 'Mathématiques',
          enseignantId: '1',
          enseignantNom: 'Paul Andriamaro',
          heuresParSemaine: 4,
        ),
        Matiere(
          id: 'm2',
          nom: 'Français',
          enseignantId: '2',
          enseignantNom: 'Hanta Rasoa',
          heuresParSemaine: 3,
        ),
        Matiere(
          id: 'm3',
          nom: 'Physique',
          enseignantId: '1',
          enseignantNom: 'Paul Andriamaro',
          heuresParSemaine: 3,
        ),
      ],
    ),
    Classe(
      id: '2',
      nom: 'Première B',
      niveau: 'Première',
      anneeScolaire: '2025-2026',
      etudiantIds: ['3'],
      matieres: [
        Matiere(
          id: 'm4',
          nom: 'Histoire',
          enseignantId: '2',
          enseignantNom: 'Hanta Rasoa',
          heuresParSemaine: 2,
        ),
      ],
    ),
  ];

  final List<Matiere> _toutesLesMatieres = [
    Matiere(
      id: 'tm1',
      nom: 'Mathématiques',
      enseignantId: '1',
      enseignantNom: 'Paul Andriamaro',
      heuresParSemaine: 4,
    ),
    Matiere(
      id: 'tm2',
      nom: 'Français',
      enseignantId: '2',
      enseignantNom: 'Hanta Rasoa',
      heuresParSemaine: 3,
    ),
    Matiere(
      id: 'tm3',
      nom: 'Physique',
      enseignantId: '1',
      enseignantNom: 'Paul Andriamaro',
      heuresParSemaine: 3,
    ),
    Matiere(
      id: 'tm4',
      nom: 'Histoire',
      enseignantId: '2',
      enseignantNom: 'Hanta Rasoa',
      heuresParSemaine: 2,
    ),
    Matiere(
      id: 'tm5',
      nom: 'Anglais',
      enseignantId: '',
      enseignantNom: 'Non assigné',
      heuresParSemaine: 2,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _ajouterOuModifierClasse([Classe? classe]) async {
    final result = await Navigator.push<Classe>(
      context,
      MaterialPageRoute(
        builder: (_) => FormulaireClasse(classe: classe),
      ),
    );
    if (result != null) {
      setState(() {
        final index = _classes.indexWhere((c) => c.id == result.id);
        if (index >= 0) {
          _classes[index] = result;
        } else {
          _classes.add(result);
        }
      });
    }
  }

  void _supprimerClasse(String id) {
    setState(() => _classes.removeWhere((c) => c.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Classe supprimée')),
    );
  }

  void _ajouterMatiere() {
    final nomCtrl = TextEditingController();
    final enseignantCtrl = TextEditingController();
    final heuresCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nouvelle matière'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomCtrl,
              decoration: const InputDecoration(labelText: 'Nom de la matière'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: enseignantCtrl,
              decoration: const InputDecoration(labelText: 'Enseignant'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: heuresCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Heures / semaine'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nomCtrl.text.trim().isNotEmpty) {
                setState(() {
                  _toutesLesMatieres.add(Matiere(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    nom: nomCtrl.text.trim(),
                    enseignantId: '',
                    enseignantNom: enseignantCtrl.text.trim().isEmpty
                        ? 'Non assigné'
                        : enseignantCtrl.text.trim(),
                    heuresParSemaine: int.tryParse(heuresCtrl.text.trim()) ?? 1,
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  void _supprimerMatiere(String id) {
    setState(() => _toutesLesMatieres.removeWhere((m) => m.id == id));
  }

  Color _couleurNiveau(String niveau) {
    switch (niveau) {
      case 'Terminale':
        return Colors.indigo;
      case 'Première':
        return Colors.teal;
      case 'Seconde':
        return Colors.orange;
      default:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matières & Classes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.class_), text: 'Classes'),
            Tab(icon: Icon(Icons.book), text: 'Matières'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Onglet Classes
          _classes.isEmpty
              ? const Center(child: Text('Aucune classe'))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _classes.length,
                  itemBuilder: (_, i) {
                    final c = _classes[i];
                    final couleur = _couleurNiveau(c.niveau);
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailClasse(
                              classe: c,
                              onModifier: () => _ajouterOuModifierClasse(c),
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: couleur.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      c.niveau,
                                      style: TextStyle(
                                          color: couleur,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.edit, size: 18),
                                    onPressed: () =>
                                        _ajouterOuModifierClasse(c),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red, size: 18),
                                    onPressed: () => _supprimerClasse(c.id),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                c.nom,
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                c.anneeScolaire,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  _infoChip(
                                      Icons.people,
                                      '${c.nombreEtudiants} étudiant(s)',
                                      Colors.blue),
                                  const SizedBox(width: 8),
                                  _infoChip(
                                      Icons.book,
                                      '${c.matieres.length} matière(s)',
                                      Colors.purple),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

          // Onglet Matières
          ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _toutesLesMatieres.length,
            itemBuilder: (_, i) {
              final m = _toutesLesMatieres[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.purple.shade100,
                    child: Text(
                      m.nom[0],
                      style: TextStyle(
                          color: Colors.purple.shade800,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(m.nom,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle:
                      Text('${m.enseignantNom} • ${m.heuresParSemaine}h/sem'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _supprimerMatiere(m.id),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (_tabController.index == 0) {
            _ajouterOuModifierClasse();
          } else {
            _ajouterMatiere();
          }
        },
        icon: const Icon(Icons.add),
        label: Text(
            _tabController.index == 0 ? 'Ajouter classe' : 'Ajouter matière'),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label, Color couleur) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: couleur.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: couleur),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: couleur)),
        ],
      ),
    );
  }
}
