import 'package:flutter/material.dart';
import '../models/classe.dart';

class FormulaireClasse extends StatefulWidget {
  final Classe? classe;
  const FormulaireClasse({super.key, this.classe});

  @override
  State<FormulaireClasse> createState() => _FormulaireClasseState();
}

class _FormulaireClasseState extends State<FormulaireClasse> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nom;
  late TextEditingController _annee;
  late String _niveau;

  final List<String> _niveaux = [
    'Terminale',
    'Première',
    'Seconde',
    'Troisième',
    'Quatrième'
  ];

  @override
  void initState() {
    super.initState();
    _nom = TextEditingController(text: widget.classe?.nom ?? '');
    _annee = TextEditingController(
        text: widget.classe?.anneeScolaire ?? '2025-2026');
    _niveau = widget.classe?.niveau ?? 'Terminale';
  }

  @override
  void dispose() {
    _nom.dispose();
    _annee.dispose();
    super.dispose();
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final c = Classe(
        id: widget.classe?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        nom: _nom.text.trim(),
        niveau: _niveau,
        anneeScolaire: _annee.text.trim(),
        etudiantIds: widget.classe?.etudiantIds ?? [],
        matieres: widget.classe?.matieres ?? [],
      );
      Navigator.pop(context, c);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.classe != null ? 'Modifier classe' : 'Nouvelle classe'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nom,
              decoration: InputDecoration(
                labelText: 'Nom de la classe',
                hintText: 'Ex: Terminale A',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Champ requis' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _niveau,
              decoration: InputDecoration(
                labelText: 'Niveau',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              items: _niveaux
                  .map((n) => DropdownMenuItem(value: n, child: Text(n)))
                  .toList(),
              onChanged: (v) => setState(() => _niveau = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _annee,
              decoration: InputDecoration(
                labelText: 'Année scolaire',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Champ requis' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _sauvegarder,
              icon: const Icon(Icons.save),
              label: Text(widget.classe != null ? 'Modifier' : 'Ajouter'),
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
