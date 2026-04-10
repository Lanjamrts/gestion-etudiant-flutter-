import 'package:flutter/material.dart';
import '../models/emploi_du_temps.dart';

class FormulaireCours extends StatefulWidget {
  final Cours? cours;
  final String classeDefaut;

  const FormulaireCours({
    super.key,
    this.cours,
    required this.classeDefaut,
  });

  @override
  State<FormulaireCours> createState() => _FormulaireCoursState();
}

class _FormulaireCoursState extends State<FormulaireCours> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _matiere;
  late TextEditingController _enseignant;
  late TextEditingController _salle;
  late String _jour;
  late String _heureDebut;
  late String _heureFin;
  late String _classe;

  final List<String> _classes = ['Terminale', 'Première', 'Seconde'];

  @override
  void initState() {
    super.initState();
    _matiere = TextEditingController(text: widget.cours?.matiere ?? '');
    _enseignant =
        TextEditingController(text: widget.cours?.enseignantNom ?? '');
    _salle = TextEditingController(text: widget.cours?.salle ?? '');
    _jour = widget.cours?.jour ?? EmploiDuTemps.jours.first;
    _heureDebut = widget.cours?.heureDebut ?? EmploiDuTemps.heures.first;
    _heureFin = widget.cours?.heureFin ?? EmploiDuTemps.heures[1];
    _classe = widget.cours?.classe ?? widget.classeDefaut;
  }

  @override
  void dispose() {
    _matiere.dispose();
    _enseignant.dispose();
    _salle.dispose();
    super.dispose();
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final c = Cours(
        id: widget.cours?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        matiere: _matiere.text.trim(),
        enseignantNom: _enseignant.text.trim(),
        salle: _salle.text.trim(),
        jour: _jour,
        heureDebut: _heureDebut,
        heureFin: _heureFin,
        classe: _classe,
      );
      Navigator.pop(context, c);
    }
  }

  Widget _champ(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Champ requis' : null,
      ),
    );
  }

  Widget _dropdown<T>(
      String label, T value, List<T> items, void Function(T?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<T>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        items: items
            .map((i) => DropdownMenuItem(value: i, child: Text(i.toString())))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.cours != null ? 'Modifier cours' : 'Nouveau cours'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _champ('Matière', _matiere),
            _champ('Enseignant', _enseignant),
            _champ('Salle', _salle),
            _dropdown('Classe', _classe, _classes,
                (v) => setState(() => _classe = v!)),
            _dropdown('Jour', _jour, EmploiDuTemps.jours,
                (v) => setState(() => _jour = v!)),
            _dropdown('Heure de début', _heureDebut, EmploiDuTemps.heures,
                (v) => setState(() => _heureDebut = v!)),
            _dropdown('Heure de fin', _heureFin, EmploiDuTemps.heures,
                (v) => setState(() => _heureFin = v!)),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _sauvegarder,
              icon: const Icon(Icons.save),
              label: Text(widget.cours != null ? 'Modifier' : 'Ajouter'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
