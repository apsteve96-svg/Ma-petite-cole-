# Ma Petite École — Lucia

Application éducative Android privée, conçue pour accompagner Lucia dans ses apprentissages à la maison.

## Périmètre actuel

- Une seule enfant : Lucia.
- Niveau de départ : Maternelle 2 (environ 4–5 ans).
- Utilisation familiale privée, sans comptes publics ni espace enseignant.
- Fonctionnement hors ligne, sans serveur ni abonnement.
- Progression enregistrée localement sur l'appareil avec les étoiles et les activités terminées.
- Activités courtes, ludiques et en français.

## Coût et confidentialité

Le projet est conçu pour fonctionner sans dépense récurrente : aucune base de données hébergée, aucun abonnement, aucune API payante et aucune publicité. Les progrès restent sur l'appareil. Il est recommandé de conserver une sauvegarde de l'appareil pour éviter de perdre les données locales.

Aucun mot de passe, secret ou clé privée ne doit être commité dans ce dépôt.

## Démarrage

Prérequis : Flutter stable et Android SDK.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## État du projet

Les fonctionnalités ne sont considérées prêtes pour un usage fiable qu'après réussite des tests automatisés, essais sur appareil Android et vérification de la sauvegarde locale.

