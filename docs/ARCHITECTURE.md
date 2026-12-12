# Architecture technique

## Vue d'ensemble

L'application mobile est construite en Flutter. Le domaine métier est séparé de l'interface afin de permettre l'évolution des écrans et des services sans réécrire les activités.

## Couches mobiles

- Présentation : écrans, navigation, composants accessibles et états UI.
- Domaine : modèles, règles de progression, validation des réponses et cas d'usage.
- Données : dépôts, cache local, synchronisation et adaptateurs réseau.
- Services : audio, stockage local, journalisation et notifications parentales.

## Backend cible

PostgreSQL avec API sécurisée et contrôle d'accès côté serveur. Supabase peut être retenu pour accélérer l'authentification, la base, le stockage et les fonctions serveur, après validation de la région d'hébergement, des coûts, des sauvegardes et des exigences de protection des données.

## Modèle de données cible

- guardians
- learners (pseudonyme, tranche d'âge/niveau ; minimiser les données identifiantes)
- institutions
- classes
- enrollments
- learning_domains
- skills
- activities
- activity_versions
- questions
- assets
- attempts
- progress_summaries
- consent_records
- audit_events

Les données d'identité des adultes doivent être séparées autant que possible des profils pédagogiques des enfants.

## Hors connexion et synchronisation

- Les packs de contenus publiés sont versionnés et téléchargés explicitement.
- Les réponses et événements de progression sont enregistrés localement.
- La synchronisation est idempotente et reprend après interruption.
- Les conflits de progression sont résolus côté serveur avec des règles documentées.
- Les données sensibles ne sont pas stockées dans des journaux applicatifs.

## Sécurité

- Contrôle d'accès par rôle et par relation parent/enfant ou enseignant/classe.
- Autorisation côté serveur ; ne jamais se fier uniquement à l'interface mobile.
- Secrets uniquement dans les variables d'environnement ou un gestionnaire de secrets.
- Chiffrement en transit ; protection du stockage local à évaluer selon les données conservées.
- Sauvegardes vérifiées et procédure de restauration testée.
- Journalisation limitée et sans contenu personnel inutile.

## Évolutivité

Commencer par un backend modulaire et une base PostgreSQL correctement indexée. Mesurer les usages avant d'introduire des microservices. Les médias lourds sont servis depuis un stockage objet/CDN avec formats optimisés.
