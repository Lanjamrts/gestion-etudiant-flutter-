import 'package:flutter/material.dart';
import '../models/etudiant.dart';

class NotesScreen extends StatefulWidget {
  final Etudiant etudiant;
  const NotesScreen({super.key, required this.etudiant});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _matiereCtrl = TextEditingController();
  final _valeurCtrl = TextEditingController();

  void _ajouterNote() {
    final matiere = _matiereCtrl.text.trim();
    final valeur = double.tryParse(_valeurCtrl.text.trim());
    if (matiere.isEmpty || valeur == null || valeur < 0 || valeur > 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Vérifiez les champs (note entre 0 et 20)')),
      );
      return;
    }
    setState(() {
      widget.etudiant.notes.add({'matiere': matiere, 'valeur': valeur});
      _matiereCtrl.clear();
      _valeurCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes — ${widget.etudiant.prenom}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _matiereCtrl,
                    decoration: InputDecoration(
                      labelText: 'Matière',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _valeurCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Note /20',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _ajouterNote,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          if (widget.etudiant.notes.isNotEmpty)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Moyenne générale : ',
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  Text(
                    widget.etudiant.moyenne.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: widget.etudiant.moyenne >= 10
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  const Text(' / 20'),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: widget.etudiant.notes.isEmpty
                ? const Center(child: Text('Aucune note enregistrée'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: widget.etudiant.notes.length,
                    itemBuilder: (_, i) {
                      final note = widget.etudiant.notes[i];
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: ListTile(
                          leading: const Icon(Icons.book),
                          title: Text(note['matiere']),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: (note['valeur'] as double) >= 10
                                      ? Colors.green.shade100
                                      : Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${note['valeur']} / 20',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: (note['valeur'] as double) >= 10
                                        ? Colors.green.shade800
                                        : Colors.red.shade800,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => setState(
                                    () => widget.etudiant.notes.removeAt(i)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
