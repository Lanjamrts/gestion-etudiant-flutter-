import 'package:flutter/material.dart';
import '../models/paiement.dart';

class FormulairePaiement extends StatefulWidget {
  final Paiement? paiement;
  const FormulairePaiement({super.key, this.paiement});

  @override
  State<FormulairePaiement> createState() => _FormulairePaiementState();
}

class _FormulairePaiementState extends State<FormulairePaiement> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomEtudiant;
  late TextEditingController _montantTotal;
  late TextEditingController _montantPaye;
  late TextEditingController _annee;
  late TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    _nomEtudiant =
        TextEditingController(text: widget.paiement?.etudiantNom ?? '');
    _montantTotal = TextEditingController(
        text: widget.paiement?.montantTotal.toStringAsFixed(0) ?? '');
    _montantPaye = TextEditingController(
        text: widget.paiement?.montantPaye.toStringAsFixed(0) ?? '');
    _annee = TextEditingController(
        text: widget.paiement?.anneeScolarire ?? '2025-2026');
    _notes = TextEditingController(text: widget.paiement?.notes ?? '');
  }

  @override
  void dispose() {
    _nomEtudiant.dispose();
    _montantTotal.dispose();
    _montantPaye.dispose();
    _annee.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final p = Paiement(
        id: widget.paiement?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        etudiantId: widget.paiement?.etudiantId ?? '',
        etudiantNom: _nomEtudiant.text.trim(),
        montantTotal: double.parse(_montantTotal.text.trim()),
        montantPaye: double.parse(_montantPaye.text.trim()),
        dateDernierpaiement: DateTime.now(),
        anneeScolarire: _annee.text.trim(),
        notes: _notes.text.trim(),
      );
      Navigator.pop(context, p);
    }
  }

  Widget _champ(String label, TextEditingController ctrl,
      {TextInputType type = TextInputType.text,
      bool required = true,
      int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        validator: required
            ? (v) {
                if (v == null || v.isEmpty) return 'Champ requis';
                if (type == TextInputType.number &&
                    double.tryParse(v) == null) {
                  return 'Entrez un nombre valide';
                }
                return null;
              }
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.paiement != null ? 'Modifier paiement' : 'Nouveau paiement'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _champ('Nom de l\'étudiant', _nomEtudiant),
            _champ('Année scolaire', _annee),
            _champ('Montant total (Ar)', _montantTotal,
                type: TextInputType.number),
            _champ('Montant payé (Ar)', _montantPaye,
                type: TextInputType.number),
            _champ('Notes', _notes, required: false, maxLines: 3),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _sauvegarder,
              icon: const Icon(Icons.save),
              label: Text(widget.paiement != null ? 'Modifier' : 'Ajouter'),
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
