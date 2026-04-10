class Cours {
  String id;
  String matiere;
  String enseignantNom;
  String salle;
  String jour;
  String heureDebut;
  String heureFin;
  String classe;

  Cours({
    required this.id,
    required this.matiere,
    required this.enseignantNom,
    required this.salle,
    required this.jour,
    required this.heureDebut,
    required this.heureFin,
    required this.classe,
  });
}

class EmploiDuTemps {
  static const List<String> jours = [
    'Lundi',
    'Mardi',
    'Mercredi',
    'Jeudi',
    'Vendredi'
  ];

  static const List<String> heures = [
    '07:00',
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '12:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
    '17:00'
  ];
}
