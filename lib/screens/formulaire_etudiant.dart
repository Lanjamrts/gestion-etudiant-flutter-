import 'package:flutter/material.dart';
import '../models/etudiant.dart';

class FormulaireEtudiant extends StatefulWidget {
  final Etudiant? etudiant;
  const FormulaireEtudiant({super.key, this.etudiant});

  @override
  State<FormulaireEtudiant> createState() => _FormulaireEtudiantState();
}

class _FormulaireEtudiantState extends State<FormulaireEtudiant> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nom;
  late TextEditingController _prenom;
  late TextEditingController _email;
  late TextEditingController _filiere;

  @override
  void initState() {
    super.initState();
    _nom = TextEditingController(text: widget.etudiant?.nom ?? '');
    _prenom = TextEditingController(text: widget.etudiant?.prenom ?? '');
    _email = TextEditingController(text: widget.etudiant?.email ?? '');
    _filiere = TextEditingController(text: widget.etudiant?.filiere ?? '');
  }

  @override
  void dispose() {
    _nom.dispose();
    _prenom.dispose();
    _email.dispose();
    _filiere.dispose();
    super.dispose();
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final e = Etudiant(
        id: widget.etudiant?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nom: _nom.text.trim(),
        prenom: _prenom.text.trim(),
        email: _email.text.trim(),
        filiere: _filiere.text.trim(),
        notes: widget.etudiant?.notes,
        presences: widget.etudiant?.presences,
      );
      Navigator.pop(context, e);
    }
  }

  Widget _champ(String label, TextEditingController ctrl,
      {TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Champ requis' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isModif = widget.etudiant != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isModif ? 'Modifier étudiant' : 'Nouvel étudiant'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _champ('Nom', _nom),
            _champ('Prénom', _prenom),
            _champ('Email', _email, type: TextInputType.emailAddress),
            _champ('Filière', _filiere),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _sauvegarder,
              icon: const Icon(Icons.save),
              label: Text(isModif ? 'Modifier' : 'Ajouter'),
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
