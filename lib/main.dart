import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaPetiteEcoleApp());
}

class MaPetiteEcoleApp extends StatelessWidget {
  const MaPetiteEcoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF287C72);

    return MaterialApp(
      title: 'Ma Petite École',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF3),
        fontFamily: 'Roboto',
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
      home: const LearningHomePage(),
    );
  }
}

class LearningHomePage extends StatelessWidget {
  const LearningHomePage({super.key});

  static const activities = <LearningActivity>[
    LearningActivity(
      title: 'Je découvre les lettres',
      subtitle: 'Écouter, reconnaître et associer',
      icon: Icons.abc_rounded,
      color: Color(0xFFE7F2FF),
      tag: 'LANGAGE',
    ),
    LearningActivity(
      title: 'Je joue avec les nombres',
      subtitle: 'Compter de 1 à 10',
      icon: Icons.calculate_rounded,
      color: Color(0xFFFFEEDB),
      tag: 'MATHÉMATIQUES',
    ),
    LearningActivity(
      title: 'Formes et couleurs',
      subtitle: 'Observer et classer',
      icon: Icons.palette_rounded,
      color: Color(0xFFF3E9FF),
      tag: 'ÉVEIL',
    ),
    LearningActivity(
      title: 'Le monde qui m’entoure',
      subtitle: 'Animaux, nature et vie quotidienne',
      icon: Icons.nature_people_rounded,
      color: Color(0xFFE5F4E7),
      tag: 'DÉCOUVERTE',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDDF1E9),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Color(0xFF287C72),
                          size: 29,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MA PETITE ÉCOLE',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.4,
                              ),
                            ),
                            Text(
                              'J’apprends en m’amusant',
                              style: TextStyle(
                                color: Color(0xFF68736E),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Espace parent',
                        onPressed: () => _showParentNotice(context),
                        icon: const Icon(Icons.family_restroom_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF287C72), Color(0xFF55A58B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BONJOUR, PETIT EXPLORATEUR !',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Prêt à apprendre\nquelque chose de nouveau ?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            height: 1.15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Choisis une activité et amuse-toi !',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'MES ACTIVITÉS',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                      color: Color(0xFF43534C),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...activities.map(
                    (activity) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ActivityCard(
                        activity: activity,
                        onTap: () => _showActivityNotice(context, activity),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Chaque activité sera conçue pour progresser à son rythme, '
                    'avec des consignes audio et un fonctionnement hors connexion.',
                    style: TextStyle(
                      color: Color(0xFF68736E),
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void _showParentNotice(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Espace parent'),
        content: const Text(
          'Le tableau de bord parent sera activé avec le système de comptes '
          'et de suivi sécurisé.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  static void _showActivityNotice(
    BuildContext context,
    LearningActivity activity,
  ) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(activity.title),
        content: const Text(
          'Cette rubrique est créée dans le socle initial. '
          'Les leçons et exercices interactifs seront ajoutés '
          'progressivement après validation pédagogique.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }
}

class LearningActivity {
  const LearningActivity({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.tag,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String tag;
}

class ActivityCard extends StatelessWidget {
  const ActivityCard({
    required this.activity,
    required this.onTap,
    super.key,
  });

  final LearningActivity activity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFECEFEA)),
          ),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: activity.color,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(activity.icon, size: 31),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.tag,
                      style: const TextStyle(
                        color: Color(0xFF287C72),
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      activity.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      activity.subtitle,
                      style: const TextStyle(
                        color: Color(0xFF68736E),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF87938D),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
