import 'package:flutter/material.dart';
import '../models/enseignant.dart';

class FormulaireEnseignant extends StatefulWidget {
  final Enseignant? enseignant;
  const FormulaireEnseignant({super.key, this.enseignant});

  @override
  State<FormulaireEnseignant> createState() => _FormulaireEnseignantState();
}

class _FormulaireEnseignantState extends State<FormulaireEnseignant> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nom;
  late TextEditingController _prenom;
  late TextEditingController _email;
  late TextEditingController _telephone;
  late TextEditingController _matiereCtrl;
  late List<String> _matieres;

  @override
  void initState() {
    super.initState();
    _nom = TextEditingController(text: widget.enseignant?.nom ?? '');
    _prenom = TextEditingController(text: widget.enseignant?.prenom ?? '');
    _email = TextEditingController(text: widget.enseignant?.email ?? '');
    _telephone =
        TextEditingController(text: widget.enseignant?.telephone ?? '');
    _matiereCtrl = TextEditingController();
    _matieres = List.from(widget.enseignant?.matieres ?? []);
  }

  @override
  void dispose() {
    _nom.dispose();
    _prenom.dispose();
    _email.dispose();
    _telephone.dispose();
    _matiereCtrl.dispose();
    super.dispose();
  }

  void _ajouterMatiere() {
    final m = _matiereCtrl.text.trim();
    if (m.isNotEmpty && !_matieres.contains(m)) {
      setState(() {
        _matieres.add(m);
        _matiereCtrl.clear();
      });
    }
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final e = Enseignant(
        id: widget.enseignant?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nom: _nom.text.trim(),
        prenom: _prenom.text.trim(),
        email: _email.text.trim(),
        telephone: _telephone.text.trim(),
        matieres: _matieres,
      );
      Navigator.pop(context, e);
    }
  }

  Widget _champ(String label, TextEditingController ctrl,
      {TextInputType type = TextInputType.text, bool required = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Champ requis' : null
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isModif = widget.enseignant != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isModif ? 'Modifier enseignant' : 'Nouvel enseignant'),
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
            _champ('Téléphone', _telephone,
                type: TextInputType.phone, required: false),
            const Text('Matières enseignées',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _matiereCtrl,
                    decoration: InputDecoration(
                      hintText: 'Ex: Mathématiques',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onSubmitted: (_) => _ajouterMatiere(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _ajouterMatiere,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: _matieres
                  .map((m) => Chip(
                        label: Text(m),
                        onDeleted: () => setState(() => _matieres.remove(m)),
                        backgroundColor: Colors.orange.shade100,
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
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
