class Matiere {
  String id;
  String nom;
  String enseignantId;
  String enseignantNom;
  int heuresParSemaine;

  Matiere({
    required this.id,
    required this.nom,
    required this.enseignantId,
    required this.enseignantNom,
    required this.heuresParSemaine,
  });
}

class Classe {
  String id;
  String nom;
  String niveau;
  String anneeScolaire;
  List<String> etudiantIds;
  List<Matiere> matieres;

  Classe({
    required this.id,
    required this.nom,
    required this.niveau,
    required this.anneeScolaire,
    List<String>? etudiantIds,
    List<Matiere>? matieres,
  })  : etudiantIds = etudiantIds ?? [],
        matieres = matieres ?? [];

  int get nombreEtudiants => etudiantIds.length;
}
