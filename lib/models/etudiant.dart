class Etudiant {
  String id;
  String nom;
  String prenom;
  String email;
  String filiere;
  List<Map<String, dynamic>> notes;
  List<Map<String, dynamic>> presences;

  Etudiant({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.filiere,
    List<Map<String, dynamic>>? notes,
    List<Map<String, dynamic>>? presences,
  })  : notes = notes ?? [],
        presences = presences ?? [];

  double get moyenne {
    if (notes.isEmpty) return 0;
    double total = notes.fold(0, (sum, n) => sum + (n['valeur'] as double));
    return total / notes.length;
  }

  int get nombrePresences =>
      presences.where((p) => p['present'] == true).length;

  int get nombreAbsences =>
      presences.where((p) => p['present'] == false).length;
}
