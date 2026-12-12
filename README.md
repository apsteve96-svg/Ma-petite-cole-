# Ma Petite École

Application éducative Android conçue au Bénin, d'abord pour les enfants de Maternelle 2 (environ 4–5 ans), avec une extension prévue vers les autres niveaux de maternelle et le primaire.

## Objectifs du produit

- Proposer des apprentissages adaptés à l'âge, progressifs et ludiques.
- Fonctionner hors connexion pour les activités déjà téléchargées.
- Donner aux parents et aux enseignants un suivi compréhensible des progrès.
- Permettre à une équipe éditoriale de créer, réviser et publier des activités.
- Protéger les données et la vie privée des enfants dès la conception.

## Architecture cible

- **Application Android :** Flutter / Dart.
- **Backend :** API et base PostgreSQL (choix de déploiement à valider avant activation).
- **Contenus :** catalogue versionné d'activités, médias et métadonnées de licence.
- **Administration :** interface web séparée, avec rôles et journalisation.
- **Hors-ligne :** stockage local, synchronisation différée et gestion des conflits.

Aucun secret, mot de passe ou clé privée ne doit être commité dans ce dépôt.

## Démarrage local

Prérequis : Flutter stable et Android SDK.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## État du projet

Le dépôt vient d'être initialisé. Les fonctionnalités ne sont considérées prêtes pour la production qu'après implémentation, tests automatisés, essais sur appareils Android et validation des contenus.

## Documentation

- [Spécification produit](docs/PRODUCT_SPEC.md)
- [Architecture technique](docs/ARCHITECTURE.md)
- [Politique des ressources et licences](docs/CONTENT_LICENSING.md)
- [Plan de qualité et sécurité](docs/QUALITY_AND_SECURITY.md)
