import 'package:flutter/material.dart';
import '../models/paiement.dart';

class DetailPaiement extends StatelessWidget {
  final Paiement paiement;
  final VoidCallback onModifier;

  const DetailPaiement({
    super.key,
    required this.paiement,
    required this.onModifier,
  });

  Color get _couleur {
    switch (paiement.statut) {
      case StatutPaiement.paye:
        return Colors.green;
      case StatutPaiement.partiel:
        return Colors.orange;
      case StatutPaiement.impaye:
        return Colors.red;
    }
  }

  String get _labelStatut {
    switch (paiement.statut) {
      case StatutPaiement.paye:
        return 'Entièrement payé';
      case StatutPaiement.partiel:
        return 'Paiement partiel';
      case StatutPaiement.impaye:
        return 'Impayé';
    }
  }

  String _formatMontant(double m) => '${m.toStringAsFixed(0)} Ar';

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(paiement.etudiantNom),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onModifier),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Statut principal
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _couleur.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _couleur.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                Icon(
                    _couleur == Colors.green
                        ? Icons.check_circle
                        : _couleur == Colors.orange
                            ? Icons.warning_amber
                            : Icons.cancel,
                    color: _couleur,
                    size: 48),
                const SizedBox(height: 8),
                Text(_labelStatut,
                    style: TextStyle(
                        color: _couleur,
                        fontWeight: FontWeight.bold,
                        fontSize: 18)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: paiement.pourcentagePaye / 100,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation(_couleur),
                    minHeight: 10,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${paiement.pourcentagePaye.toStringAsFixed(0)}% payé',
                  style: TextStyle(color: _couleur, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Détails montants
          _ligneInfo(
              'Année scolaire', paiement.anneeScolarire, Icons.calendar_today),
          _ligneInfo('Montant total', _formatMontant(paiement.montantTotal),
              Icons.account_balance),
          _ligneInfo('Montant payé', _formatMontant(paiement.montantPaye),
              Icons.payments,
              couleur: Colors.green),
          _ligneInfo('Reste à payer', _formatMontant(paiement.resteAPayer),
              Icons.money_off,
              couleur: paiement.resteAPayer > 0 ? Colors.red : Colors.green),
          _ligneInfo('Dernier paiement',
              _formatDate(paiement.dateDernierpaiement), Icons.event),
          if (paiement.notes.isNotEmpty)
            _ligneInfo('Notes', paiement.notes, Icons.note),
        ],
      ),
    );
  }

  Widget _ligneInfo(String label, String valeur, IconData icon,
      {Color? couleur}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: couleur),
        title: Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(valeur,
            style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w500, color: couleur)),
      ),
    );
  }
}
