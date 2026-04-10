import 'package:flutter/material.dart';
import '../models/etudiant.dart';

class PresencesScreen extends StatefulWidget {
  final Etudiant etudiant;
  const PresencesScreen({super.key, required this.etudiant});

  @override
  State<PresencesScreen> createState() => _PresencesScreenState();
}

class _PresencesScreenState extends State<PresencesScreen> {
  final _dateCtrl = TextEditingController();
  final _matiereCtrl = TextEditingController();

  void _ajouterPresence(bool present) {
    final date = _dateCtrl.text.trim();
    final matiere = _matiereCtrl.text.trim();
    if (date.isEmpty || matiere.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez la date et la matière')),
      );
      return;
    }
    setState(() {
      widget.etudiant.presences
          .add({'date': date, 'matiere': matiere, 'present': present});
      _dateCtrl.clear();
      _matiereCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final presences = widget.etudiant.nombrePresences;
    final absences = widget.etudiant.nombreAbsences;
    final total = presences + absences;
    final taux = total > 0 ? (presences / total * 100).toStringAsFixed(0) : '0';

    return Scaffold(
      appBar: AppBar(
        title: Text('Présences — ${widget.etudiant.prenom}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _dateCtrl,
                        decoration: InputDecoration(
                          labelText: 'Date (ex: 10/04/2026)',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _matiereCtrl,
                        decoration: InputDecoration(
                          labelText: 'Matière',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _ajouterPresence(true),
                        icon:
                            const Icon(Icons.check_circle, color: Colors.green),
                        label: const Text('Présent'),
                        style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(44)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _ajouterPresence(false),
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        label: const Text('Absent'),
                        style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(44)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _chip('$presences présences', Colors.green),
                const SizedBox(width: 8),
                _chip('$absences absences', Colors.red),
                const SizedBox(width: 8),
                _chip('Taux : $taux%', Colors.indigo),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: widget.etudiant.presences.isEmpty
                ? const Center(child: Text('Aucune présence enregistrée'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: widget.etudiant.presences.length,
                    itemBuilder: (_, i) {
                      final p = widget.etudiant.presences[i];
                      final estPresent = p['present'] as bool;
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: ListTile(
                          leading: Icon(
                            estPresent ? Icons.check_circle : Icons.cancel,
                            color: estPresent ? Colors.green : Colors.red,
                          ),
                          title: Text(p['matiere']),
                          subtitle: Text(p['date']),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: estPresent
                                      ? Colors.green.shade100
                                      : Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  estPresent ? 'Présent' : 'Absent',
                                  style: TextStyle(
                                    color: estPresent
                                        ? Colors.green.shade800
                                        : Colors.red.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => setState(() =>
                                    widget.etudiant.presences.removeAt(i)),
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

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(color: color, fontWeight: FontWeight.w500)),
    );
  }
}
