import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/progress_repository.dart';
import '../domain/catalog/activity_catalog.dart';
import '../domain/models/learning_activity.dart';
import 'activity_page.dart';
import 'tracing_page.dart';
import 'manipulation_page.dart';

class LearningHomePage extends StatefulWidget {
  const LearningHomePage({super.key});

  @override
  State<LearningHomePage> createState() => _LearningHomePageState();
}

class _LearningHomePageState extends State<LearningHomePage> {
  final _repository = ProgressRepository();
  Set<String> _completed = <String>{};
  int _stars = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final completed = await _repository.completedActivityIds();
    final stars = await _repository.totalStars();
    if (!mounted) return;
    setState(() {
      _completed = completed;
      _stars = stars;
      _loading = false;
    });
  }

  Future<void> _openActivity(LearningActivity activity) async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ActivityPage(
          activity: activity,
          progressRepository: _repository,
        ),
      ),
    );
    await _loadProgress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadProgress,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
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
                          tooltip: 'Espace de Lucia',
                          onPressed: () => _parentNotice(context),
                          icon: const Icon(Icons.family_restroom_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MATERNELLE 2',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Bonjour Lucia !',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              height: 1.15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Aujourd’hui, on apprend en s’amusant !',
                            style: TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              _Pill(
                                icon: Icons.star_rounded,
                                label: _loading ? '…' : '$_stars étoiles',
                              ),
                              const SizedBox(width: 8),
                              _Pill(
                                icon: Icons.check_circle_rounded,
                                label: _loading
                                    ? '…'
                                    : '${_completed.length}/${ActivityCatalog.activities.length} terminées',
                              ),
                            ],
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
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Material(
                        color: const Color(0xFFE8F3FF),
                        borderRadius: BorderRadius.circular(22),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const TracingPage()),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(17),
                            child: Row(children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(17),
                                ),
                                child: const Icon(Icons.gesture_rounded, color: Color(0xFF287C72), size: 31),
                              ),
                              const SizedBox(width: 13),
                              const Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('ATELIER DE GRAPHISME', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF287C72), letterSpacing: .7)),
                                  SizedBox(height: 4),
                                  Text('Je trace avec mon doigt', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                                  SizedBox(height: 3),
                                  Text('Traits, vagues, zigzags, lettres et chiffres', style: TextStyle(fontSize: 11, color: Color(0xFF68736E))),
                                ],
                              )),
                              const Icon(Icons.chevron_right_rounded),
                            ]),
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Material(
                        color: const Color(0xFFFFF1D9),
                        borderRadius: BorderRadius.circular(22),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManipulationPage())),
                          child: Padding(
                            padding: const EdgeInsets.all(17),
                            child: Row(children: [
                              Container(width: 54, height: 54, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)), child: const Icon(Icons.touch_app_rounded, color: Color(0xFFB97826), size: 31)),
                              const SizedBox(width: 13),
                              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('ATELIER DE MANIPULATION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFFB97826), letterSpacing: .7)),
                                SizedBox(height: 4),
                                Text('Je trie et je classe', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                                SizedBox(height: 3),
                                Text('Déplacer les images avec le doigt et trouver leur famille', style: TextStyle(fontSize: 11, color: Color(0xFF68736E))),
                              ])),
                              const Icon(Icons.chevron_right_rounded),
                            ]),
                          ),
                        ),
                      ),
                    ),
                    ...ActivityCatalog.activities.map(
                      (activity) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _ActivityCard(
                          activity: activity,
                          completed: _completed.contains(activity.id),
                          onTap: () => _openActivity(activity),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Les activités sont courtes et conçues pour apprendre en jouant. Les résultats sont conservés sur cet appareil.',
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
      ),
    );
  }

  Future<void> _exportBackup(BuildContext context) async {
    final backup = await _repository.exportBackup();
    await Clipboard.setData(ClipboardData(text: backup));
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sauvegarde copiée'),
        content: const Text(
          'Une copie de la progression de Lucia est dans le presse-papiers. '
          'Collez-la dans un fichier texte sûr ou conservez-la dans un endroit '
          'privé. Elle ne quitte pas cet appareil sans votre action.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }

  Future<void> _restoreBackup(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restaurer une sauvegarde ?'),
        content: const Text(
          'La progression actuelle sera remplacée par celle du texte JSON '
          'présent dans le presse-papiers. Exportez d’abord la progression '
          'actuelle si vous souhaitez la conserver.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Restaurer'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final backup = data?.text;
      if (backup == null || backup.trim().isEmpty) {
        throw const FormatException('Le presse-papiers est vide.');
      }
      await _repository.importBackup(backup);
      await _loadProgress();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Progression restaurée avec succès.')),
      );
    } on FormatException catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message.toString())),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible de restaurer cette sauvegarde.')),
      );
    }
  }

  void _showSources(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sources pédagogiques et crédits'),
        content: const SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('IFADEM / INFRE Bénin — Livret 2 Maternelle, 2e édition, 2023. Contenus pédagogiques sous licence CC BY-SA 4.0. Les ateliers et les exercices de graphisme de l’application sont des adaptations et créations originales.'),
            SizedBox(height: 12),
            SelectableText('https://www.infre-benin.org/repertoire-download.html'),
            SizedBox(height: 12),
            Text('MEMP / INFRE — Programme d’activités d’éveil et approches pédagogiques à l’enseignement maternel (édition révisée, septembre 2009). Référentiel béninois utilisé pour les domaines d’éveil, le jeu, la manipulation et l’exploration.'),
            SizedBox(height: 12),
            SelectableText('https://www.infre-benin.org/repertoire-download.html'),
            SizedBox(height: 12),
            Text('Ministère des Enseignements Maternel et Primaire — Cahier d’activités Maternelle 2 : prélecture, graphisme, pré-mathématique (2018). Référence pédagogique consultée ; les pages et illustrations ne sont pas reproduites.'),
            SizedBox(height: 12),
            SelectableText('https://bibliographie.bnb.bj/resources/book_details/7459/'),
            SizedBox(height: 12),
            Text('Papilumo — Moyenne section. Utilisé comme repère de compétences ; les fiches, textes et illustrations du site ne sont pas copiés dans l’application.'),
            SizedBox(height: 12),
            SelectableText('https://papilumo.com/niveaux/moyenne-section/'),
          ],
        )),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Fermer'))],
      ),
    );
  }

  void _parentNotice(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Espace parent de Lucia'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Petit bilan des apprentissages'),
            const SizedBox(height: 14),
            Text('Activités terminées : ${_completed.length} sur ${ActivityCatalog.activities.length}'),
            const SizedBox(height: 8),
            Text('Étoiles gagnées : $_stars ⭐'),
            const SizedBox(height: 14),
            const Text('Conseil : privilégiez des séances courtes de 10 à 15 minutes, avec des encouragements et des pauses.'),
            const SizedBox(height: 10),
            const Text('Les progrès restent enregistrés sur cet appareil. Aucun compte, serveur ou abonnement n’est requis.'),
          ],
        ),
        actions: [
          TextButton(onPressed: () { Navigator.pop(dialogContext); _showSources(context); }, child: const Text('Sources')),
          TextButton(onPressed: () { Navigator.pop(dialogContext); _restoreBackup(context); }, child: const Text('Restaurer')),
          TextButton(onPressed: () { Navigator.pop(dialogContext); _exportBackup(context); }, child: const Text('Exporter')),
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Fermer')),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.activity,
    required this.completed,
    required this.onTap,
  });

  final LearningActivity activity;
  final bool completed;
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
                  color: Color(activity.colorValue),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(activity.emoji, style: const TextStyle(fontSize: 29)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.domain.toUpperCase(),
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
              Icon(
                completed ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
                color: completed
                    ? const Color(0xFF287C72)
                    : const Color(0xFF87938D),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
