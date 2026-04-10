import 'package:flutter/material.dart';
import 'screens/liste_etudiants.dart';
import 'screens/liste_enseignants.dart';
import 'screens/emploi_du_temps.dart';
import 'screens/paiements.dart';
import 'screens/classes.dart';
import 'screens/rapports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion École',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion École'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),
          Text(
            'Tableau de bord',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Bienvenue dans votre système de gestion scolaire',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _moduleCard(
            context,
            icon: Icons.school,
            titre: 'Étudiants',
            description: 'Gérer les étudiants, notes et présences',
            couleur: Colors.indigo,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ListeEtudiants())),
          ),
          const SizedBox(height: 14),
          _moduleCard(
            context,
            icon: Icons.person_outline,
            titre: 'Enseignants',
            description: 'Gérer les enseignants et leurs matières',
            couleur: Colors.orange,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ListeEnseignants())),
          ),
          const SizedBox(height: 14),
          _moduleCard(
            context,
            icon: Icons.calendar_month,
            titre: 'Emploi du temps',
            description: 'Gérer les horaires par classe',
            couleur: Colors.amber.shade700,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const EmploiDuTempsScreen())),
          ),
          const SizedBox(height: 14),
          _moduleCard(
            context,
            icon: Icons.payment,
            titre: 'Paiement écolage',
            description: 'Suivi des paiements et écolages',
            couleur: Colors.green,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const PaiementsScreen())),
          ),
          const SizedBox(height: 14),
          _moduleCard(
            context,
            icon: Icons.class_,
            titre: 'Matières / Classes',
            description: 'Gérer les classes et les matières',
            couleur: Colors.purple,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ClassesScreen())),
          ),
          const SizedBox(height: 14),
          _moduleCard(
            context,
            icon: Icons.bar_chart,
            titre: 'Rapports',
            description: 'Statistiques générales de l\'école',
            couleur: Colors.pink,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const RapportsScreen())),
          ),
        ],
      ),
    );
  }

  Widget _moduleCard(
    BuildContext context, {
    required IconData icon,
    required String titre,
    required String description,
    required Color couleur,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: couleur.withOpacity(0.08),
          border: Border.all(color: couleur.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: couleur.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: couleur, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titre,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(description,
                      style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: couleur),
          ],
        ),
      ),
    );
  }
}
