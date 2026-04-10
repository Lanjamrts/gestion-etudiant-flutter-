enum StatutPaiement { paye, partiel, impaye }

class Paiement {
  String id;
  String etudiantId;
  String etudiantNom;
  double montantTotal;
  double montantPaye;
  DateTime dateDernierpaiement;
  String anneeScolarire;
  String notes;

  Paiement({
    required this.id,
    required this.etudiantId,
    required this.etudiantNom,
    required this.montantTotal,
    required this.montantPaye,
    required this.dateDernierpaiement,
    required this.anneeScolarire,
    this.notes = '',
  });

  double get resteAPayer => (montantTotal - montantPaye).clamp(0, montantTotal);

  double get pourcentagePaye =>
      montantTotal == 0 ? 0 : (montantPaye / montantTotal * 100).clamp(0, 100);

  StatutPaiement get statut {
    if (montantPaye >= montantTotal) return StatutPaiement.paye;
    if (montantPaye > 0) return StatutPaiement.partiel;
    return StatutPaiement.impaye;
  }
}
