# Architecture technique

## Objectif

Ma Petite École est une application Flutter privée, destinée à un seul enfant et utilisable sans connexion Internet. Elle ne nécessite ni compte, ni serveur, ni abonnement.

## Couches mobiles

- Présentation : accueil, catalogue d'activités, exercices et espace parent.
- Domaine : modèles pédagogiques et règles de validation des réponses.
- Données : dépôt local de progression avec SharedPreferences.
- Services : synthèse vocale française fournie par le moteur Android disponible sur l'appareil.

## Données conservées

- Identifiants des activités terminées.
- Meilleur nombre d'étoiles obtenu par activité.
- Aucun profil distant, compte utilisateur, identifiant publicitaire ou historique transmis à un serveur.

Les données restent dans le stockage privé de l'application. La désinstallation peut les supprimer ; une fonction d'export/import local sera ajoutée avant de considérer la sauvegarde comme complète.

## Fonctionnement hors ligne

Le catalogue d'activités est embarqué dans l'application. Les exercices, corrections et résultats fonctionnent sans réseau. La synthèse vocale dépend de la présence d'un moteur vocal français installé sur Android.

## Dépendances et coûts

Le projet utilise Flutter, shared_preferences et flutter_tts. Aucun backend, API payante, hébergement externe ou service de synchronisation n'est requis.

## Qualité

La CI GitHub vérifie l'analyse Dart, les tests automatisés et la compilation d'un APK Android debug. Une compilation CI ne remplace pas un essai sur le téléphone cible ; le rendu, le moteur vocal et les interactions tactiles doivent encore être vérifiés sur appareil réel.
