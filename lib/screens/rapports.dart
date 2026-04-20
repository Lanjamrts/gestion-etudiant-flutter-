import 'package:flutter/material.dart';

class RapportsScreen extends StatefulWidget {
  const RapportsScreen({super.key});

  @override
  State<RapportsScreen> createState() => _RapportsScreenState();
}

class _RapportsScreenState extends State<RapportsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Données simulées pour les statistiques
  final int _totalEtudiants = 3;
  final int _totalEnseignants = 2;
  final int _totalClasses = 2;
  final int _totalMatieres = 5;

  final double _totalEcolageAttendu = 1500000;
  final double _totalEcolageCollecte = 750000;

  final List<Map<String, dynamic>> _statsParClasse = [
    {
      'classe': 'Terminale A',
      'etudiants': 2,
      'moyenneGenerale': 13.5,
      'tauxPresence': 88,
      'tauxPaiement': 75,
    },
    {
      'classe': 'Première B',
      'etudiants': 1,
      'moyenneGenerale': 11.2,
      'tauxPresence': 92,
      'tauxPaiement': 50,
    },
  ];

  final List<Map<String, dynamic>> _topEtudiants = [
    {'nom': 'Jean Rakoto', 'classe': 'Terminale A', 'moyenne': 15.5},
    {'nom': 'Marie Rabe', 'classe': 'Terminale A', 'moyenne': 13.2},
    {'nom': 'Luc Rasolofo', 'classe': 'Première B', 'moyenne': 11.2},
  ];

  final List<Map<String, dynamic>> _paiementsStatut = [
    {'statut': 'Payé', 'nombre': 1, 'couleur': Colors.green},
    {'statut': 'Partiel', 'nombre': 1, 'couleur': Colors.orange},
    {'statut': 'Impayé', 'nombre': 1, 'couleur': Colors.red},
  ];

  final List<Map<String, dynamic>> _absencesParMois = [
    {'mois': 'Jan', 'absences': 5},
    {'mois': 'Fév', 'absences': 3},
    {'mois': 'Mar', 'absences': 7},
    {'mois': 'Avr', 'absences': 2},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatMontant(double m) => '${(m / 1000).toStringAsFixed(0)}k Ar';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rapports & Statistiques'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard), text: 'Général'),
            Tab(icon: Icon(Icons.school), text: 'Académique'),
            Tab(icon: Icon(Icons.payments), text: 'Financier'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ongletGeneral(),
          _ongletAcademique(),
          _ongletFinancier(),
        ],
      ),
    );
  }

  // ─── Onglet Général ───────────────────────────────────────────
  Widget _ongletGeneral() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Vue d\'ensemble',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        // Grille stats principales
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.6,
          children: [
            _carteStatPrincipale(
              'Étudiants',
              '$_totalEtudiants',
              Icons.school,
              Colors.indigo,
            ),
            _carteStatPrincipale(
              'Enseignants',
              '$_totalEnseignants',
              Icons.person,
              Colors.orange,
            ),
            _carteStatPrincipale(
              'Classes',
              '$_totalClasses',
              Icons.class_,
              Colors.purple,
            ),
            _carteStatPrincipale(
              'Matières',
              '$_totalMatieres',
              Icons.book,
              Colors.teal,
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Taux de collecte écolage
        const Text('Collecte écolage',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatMontant(_totalEcolageCollecte),
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green),
                    ),
                    Text(
                      '/ ${_formatMontant(_totalEcolageAttendu)}',
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: _totalEcolageCollecte / _totalEcolageAttendu,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: const AlwaysStoppedAnimation(Colors.green),
                    minHeight: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${(_totalEcolageCollecte / _totalEcolageAttendu * 100).toStringAsFixed(0)}% collecté',
                  style: const TextStyle(color: Colors.green, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Absences par mois
        const Text('Absences par mois',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _absencesParMois.map((m) {
                      final max = _absencesParMois
                          .map((x) => x['absences'] as int)
                          .reduce((a, b) => a > b ? a : b);
                      final hauteur = (m['absences'] as int) / max * 90;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${m['absences']}',
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 36,
                            height: hauteur,
                            decoration: BoxDecoration(
                              color: Colors.indigo.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(m['mois'],
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey)),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Onglet Académique ────────────────────────────────────────
  Widget _ongletAcademique() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Résultats par classe',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        ..._statsParClasse.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s['classe'],
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('${s['etudiants']} étudiant(s)',
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 13)),
                    const Divider(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _miniStat(
                            'Moyenne générale',
                            '${s['moyenneGenerale']}/20',
                            s['moyenneGenerale'] >= 10
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                        Expanded(
                          child: _miniStat(
                            'Taux présence',
                            '${s['tauxPresence']}%',
                            s['tauxPresence'] >= 80
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text('Présence',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: s['tauxPresence'] / 100,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation(
                          s['tauxPresence'] >= 80
                              ? Colors.green
                              : Colors.orange,
                        ),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 8),
        const Text('Classement des étudiants',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: _topEtudiants.asMap().entries.map((entry) {
              final i = entry.key;
              final e = entry.value;
              final medals = ['🥇', '🥈', '🥉'];
              return ListTile(
                leading: Text(
                  i < 3 ? medals[i] : '${i + 1}.',
                  style: const TextStyle(fontSize: 20),
                ),
                title: Text(e['nom'],
                    style: const TextStyle(fontWeight: FontWeight.w500)),
                subtitle:
                    Text(e['classe'], style: const TextStyle(fontSize: 12)),
                trailing: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (e['moyenne'] as double) >= 10
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${e['moyenne']}/20',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: (e['moyenne'] as double) >= 10
                          ? Colors.green.shade700
                          : Colors.red.shade700,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ─── Onglet Financier ─────────────────────────────────────────
  Widget _ongletFinancier() {
    final reste = _totalEcolageAttendu - _totalEcolageCollecte;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Rapport financier',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        // 3 cartes financières
        Row(
          children: [
            Expanded(
              child: _carteFinance(
                'Attendu',
                _formatMontant(_totalEcolageAttendu),
                Colors.indigo,
                Icons.account_balance,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _carteFinance(
                'Collecté',
                _formatMontant(_totalEcolageCollecte),
                Colors.green,
                Icons.check_circle,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _carteFinance(
                'Reste',
                _formatMontant(reste),
                Colors.red,
                Icons.warning,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Statut paiements
        const Text('Répartition des paiements',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: _paiementsStatut.map((p) {
                final total = _paiementsStatut.fold(
                    0, (sum, x) => sum + (x['nombre'] as int));
                final pct = (p['nombre'] as int) / total;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: p['couleur'] as Color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(p['statut'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                          Text(
                            '${p['nombre']} étudiant(s) — ${(pct * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: pct,
                          backgroundColor: Colors.grey.shade200,
                          valueColor:
                              AlwaysStoppedAnimation(p['couleur'] as Color),
                          minHeight: 8,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Taux de recouvrement par classe
        const Text('Recouvrement par classe',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ..._statsParClasse.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(s['classe'],
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          '${s['tauxPaiement']}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: s['tauxPaiement'] >= 75
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: s['tauxPaiement'] / 100,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation(
                          s['tauxPaiement'] >= 75
                              ? Colors.green
                              : Colors.orange,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  // ─── Widgets utilitaires ──────────────────────────────────────
  Widget _carteStatPrincipale(
      String label, String valeur, IconData icon, Color couleur) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: couleur.withOpacity(0.08),
        border: Border.all(color: couleur.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: couleur, size: 24),
          const SizedBox(height: 8),
          Text(valeur,
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: couleur)),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String valeur, Color couleur) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        const SizedBox(height: 2),
        Text(valeur,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: couleur)),
      ],
    );
  }

  Widget _carteFinance(
      String label, String valeur, Color couleur, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: couleur.withOpacity(0.08),
        border: Border.all(color: couleur.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: couleur, size: 20),
          const SizedBox(height: 6),
          Text(valeur,
              style: TextStyle(
                  fontSize: 14, fontWeight: FontWeight.bold, color: couleur)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}
