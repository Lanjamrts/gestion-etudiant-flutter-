import 'package:flutter/material.dart';
import '../models/paiement.dart';
import 'formulaire_paiement.dart';
import 'detail_paiement.dart';

class PaiementsScreen extends StatefulWidget {
  const PaiementsScreen({super.key});

  @override
  State<PaiementsScreen> createState() => _PaiementsScreenState();
}

class _PaiementsScreenState extends State<PaiementsScreen> {
  String _filtreStatut = 'Tous';
  String _recherche = '';

  final List<Paiement> _paiements = [
    Paiement(
      id: '1',
      etudiantId: '1',
      etudiantNom: 'Jean Rakoto',
      montantTotal: 500000,
      montantPaye: 500000,
      dateDernierpaiement: DateTime(2026, 1, 10),
      anneeScolarire: '2025-2026',
    ),
    Paiement(
      id: '2',
      etudiantId: '2',
      etudiantNom: 'Marie Rabe',
      montantTotal: 500000,
      montantPaye: 250000,
      dateDernierpaiement: DateTime(2026, 2, 5),
      anneeScolarire: '2025-2026',
      notes: 'Paiement en deux tranches convenu',
    ),
    Paiement(
      id: '3',
      etudiantId: '3',
      etudiantNom: 'Luc Rasolofo',
      montantTotal: 500000,
      montantPaye: 0,
      dateDernierpaiement: DateTime(2026, 1, 1),
      anneeScolarire: '2025-2026',
      notes: 'En attente de paiement',
    ),
  ];

  List<Paiement> get _filtres {
    return _paiements.where((p) {
      final matchRecherche =
          p.etudiantNom.toLowerCase().contains(_recherche.toLowerCase());
      final matchStatut = _filtreStatut == 'Tous' ||
          (_filtreStatut == 'Payé' && p.statut == StatutPaiement.paye) ||
          (_filtreStatut == 'Partiel' && p.statut == StatutPaiement.partiel) ||
          (_filtreStatut == 'Impayé' && p.statut == StatutPaiement.impaye);
      return matchRecherche && matchStatut;
    }).toList();
  }

  double get _totalCollecte =>
      _paiements.fold(0, (sum, p) => sum + p.montantPaye);

  double get _totalAttendu =>
      _paiements.fold(0, (sum, p) => sum + p.montantTotal);

  double get _totalReste => _paiements.fold(0, (sum, p) => sum + p.resteAPayer);

  void _ajouterOuModifier([Paiement? paiement]) async {
    final result = await Navigator.push<Paiement>(
      context,
      MaterialPageRoute(
        builder: (_) => FormulairePaiement(paiement: paiement),
      ),
    );
    if (result != null) {
      setState(() {
        final index = _paiements.indexWhere((p) => p.id == result.id);
        if (index >= 0) {
          _paiements[index] = result;
        } else {
          _paiements.add(result);
        }
      });
    }
  }

  void _supprimer(String id) {
    setState(() => _paiements.removeWhere((p) => p.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Paiement supprimé')),
    );
  }

  Color _couleurStatut(StatutPaiement statut) {
    switch (statut) {
      case StatutPaiement.paye:
        return Colors.green;
      case StatutPaiement.partiel:
        return Colors.orange;
      case StatutPaiement.impaye:
        return Colors.red;
    }
  }

  String _labelStatut(StatutPaiement statut) {
    switch (statut) {
      case StatutPaiement.paye:
        return 'Payé';
      case StatutPaiement.partiel:
        return 'Partiel';
      case StatutPaiement.impaye:
        return 'Impayé';
    }
  }

  String _formatMontant(double montant) {
    return '${montant.toStringAsFixed(0)} Ar';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement écolage'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Cartes récapitulatives
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _statCard('Total attendu', _formatMontant(_totalAttendu),
                    Colors.indigo),
                const SizedBox(width: 8),
                _statCard(
                    'Collecté', _formatMontant(_totalCollecte), Colors.green),
                const SizedBox(width: 8),
                _statCard('Reste', _formatMontant(_totalReste), Colors.red),
              ],
            ),
          ),
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un étudiant...',
                prefixIcon: const Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
              ),
              onChanged: (v) => setState(() => _recherche = v),
            ),
          ),
          const SizedBox(height: 10),
          // Filtres statut
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: ['Tous', 'Payé', 'Partiel', 'Impayé']
                  .map((f) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(f),
                          selected: _filtreStatut == f,
                          onSelected: (_) => setState(() => _filtreStatut = f),
                          selectedColor: Colors.indigo.shade100,
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          // Liste
          Expanded(
            child: _filtres.isEmpty
                ? const Center(child: Text('Aucun résultat'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filtres.length,
                    itemBuilder: (_, i) {
                      final p = _filtres[i];
                      final couleur = _couleurStatut(p.statut);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPaiement(
                                paiement: p,
                                onModifier: () => _ajouterOuModifier(p),
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        p.etudiantNom,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: couleur.withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        _labelStatut(p.statut),
                                        style: TextStyle(
                                            color: couleur,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    IconButton(
                                      icon: const Icon(Icons.edit, size: 18),
                                      onPressed: () => _ajouterOuModifier(p),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                    const SizedBox(width: 8),
                                    IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red, size: 18),
                                      onPressed: () => _supprimer(p.id),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                // Barre de progression
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: p.pourcentagePaye / 100,
                                    backgroundColor: Colors.grey.shade200,
                                    valueColor: AlwaysStoppedAnimation(couleur),
                                    minHeight: 6,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Payé : ${_formatMontant(p.montantPaye)}',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.green.shade700),
                                    ),
                                    Text(
                                      'Reste : ${_formatMontant(p.resteAPayer)}',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.red.shade700),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _ajouterOuModifier(),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }

  Widget _statCard(String label, String valeur, Color couleur) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: couleur.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: couleur.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(valeur,
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.bold, color: couleur)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
