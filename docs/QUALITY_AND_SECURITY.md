# Qualité, sécurité et protection de Lucia

## Périmètre

- Application privée utilisée à la maison pour une seule enfant.
- Pas de compte, backend, synchronisation distante, publicité ou achat intégré.
- Données de progression limitées aux identifiants d'activités terminées et aux étoiles.
- Sauvegarde et restauration déclenchées manuellement par un adulte.

## Vérifications requises

- Analyse statique Dart sans avertissements bloquants.
- Tests unitaires du catalogue et de la progression.
- Tests de validation des sauvegardes JSON, y compris les données invalides.
- Compilation Android automatisée par GitHub Actions.
- Essais sur le téléphone cible : affichage, tailles tactiles, audio français, fonctionnement hors ligne et restauration réelle.

## Protection des données

- Aucun renseignement personnel supplémentaire sur l'enfant n'est nécessaire.
- Aucune donnée de progression n'est envoyée à un serveur.
- Le presse-papiers ne reçoit une sauvegarde qu'après action explicite de l'adulte.
- La restauration remplace la progression locale après confirmation.
- Les sauvegardes exportées peuvent contenir les progrès de l'enfant : les conserver dans un emplacement privé et ne pas les publier.

## Limites connues

- La désinstallation peut effacer les données locales si aucune sauvegarde n'a été conservée.
- La synthèse vocale dépend du moteur Android et de la voix française installée.
- Les validations CI ne prouvent pas le bon fonctionnement sur le téléphone physique ; un essai sur l'appareil reste indispensable.

## Livraison

Avant de déclarer l'application prête à l'usage quotidien :
1. obtenir une CI verte sur le dernier commit ;
2. installer l'APK sur le téléphone cible ;
3. vérifier plusieurs activités avec l'enfant ;
4. tester une exportation puis une restauration ;
5. vérifier le comportement hors ligne et la synthèse vocale.
