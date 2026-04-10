import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import 'notes.dart';
import 'presences.dart';

class DetailEtudiant extends StatelessWidget {
  final Etudiant etudiant;
  final VoidCallback onModifier;

  const DetailEtudiant({
    super.key,
    required this.etudiant,
    required this.onModifier,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${etudiant.prenom} ${etudiant.nom}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onModifier),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Text(
                etudiant.prenom[0] + etudiant.nom[0],
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _infoCard('Email', etudiant.email, Icons.email),
          _infoCard('Filière', etudiant.filiere, Icons.school),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _statCard('Moyenne', etudiant.moyenne.toStringAsFixed(1),
                    Colors.indigo),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                    'Présences', '${etudiant.nombrePresences}', Colors.green),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                    'Absences', '${etudiant.nombreAbsences}', Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => NotesScreen(etudiant: etudiant)),
            ),
            icon: const Icon(Icons.grade),
            label: const Text('Gérer les notes'),
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48)),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => PresencesScreen(etudiant: etudiant)),
            ),
            icon: const Icon(Icons.calendar_today),
            label: const Text('Liste de présence'),
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48)),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String label, String valeur, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(valeur, style: const TextStyle(fontSize: 15)),
      ),
    );
  }

  Widget _statCard(String label, String valeur, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(valeur,
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: TextStyle(fontSize: 12, color: color)),
        ],
      ),
    );
  }
}
