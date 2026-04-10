class Enseignant {
  String id;
  String nom;
  String prenom;
  String email;
  String telephone;
  List<String> matieres;

  Enseignant({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
    List<String>? matieres,
  }) : matieres = matieres ?? [];

  String get nomComplet => '$prenom $nom';

  String get matieresLabel =>
      matieres.isEmpty ? 'Aucune matière' : matieres.join(', ');
}
