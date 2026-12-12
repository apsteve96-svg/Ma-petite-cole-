# Backend Supabase — Ma Petite École

## Architecture mise en place dans l'application

- Supabase Auth pour les comptes parent par e-mail et mot de passe.
- Profils enfants minimisés : prénom/pseudonyme affiché et niveau scolaire uniquement.
- PostgreSQL pour les profils, enfants, activités publiées et progrès.
- Row Level Security (RLS) sur toutes les tables exposées.
- Clé publishable uniquement côté Android. Aucune clé secrète ou service-role dans l'APK.
- Le stockage local existant reste utilisable hors connexion. La synchronisation cloud par enfant est isolée dans `CloudProgressRepository`.

## Configuration Android

Fournir les paramètres au moment du build, sans les committer :

```bash
flutter build apk --release \
  --dart-define=SUPABASE_URL=https://VOTRE_REF.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_VOTRE_CLE
```

La clé publishable peut être embarquée dans une application mobile lorsqu'elle est protégée par RLS et des privilèges minimaux. Ne jamais embarquer `service_role`, `sb_secret_*`, mot de passe PostgreSQL ou token d'administration.

## Schéma SQL

Le fichier `supabase/schema.sql` décrit le schéma initial et ses politiques. Il ne doit être appliqué qu'au projet Supabase dédié à Ma Petite École, après vérification du projet cible. Les projets Supabase déjà présents dans le compte sont utilisés par d'autres produits et ne sont pas réaffectés automatiquement.

## Flux de compte parent

1. Le parent crée un compte e-mail/mot de passe.
2. Si la confirmation e-mail est activée, il confirme son adresse.
3. À la première connexion réussie, l'application crée son profil avec le rôle `parent`.
4. Le parent crée les profils enfants et choisit leur niveau.
5. Les progrès cloud sont enregistrés sous l'identifiant de l'enfant ; les politiques RLS vérifient la propriété côté base.

## Rôles enseignants et administrateurs

Le rôle est protégé contre l'auto-promotion : le client ne peut créer qu'un profil `parent` et ne dispose pas du droit de modifier la colonne `role`. Les comptes enseignants et administrateurs devront être attribués par un opérateur de confiance côté base/serveur, jamais depuis les métadonnées modifiables du compte utilisateur.

## Limites avant activation

Le dépôt contient le client et le schéma, mais le backend hébergé n'est pas encore lié ni migré : aucun identifiant de projet dédié à Ma Petite École n'a été trouvé. Les projets Supabase existants visibles sont `sportime-core` et `lassiprono-core`; ils ne seront pas modifiés pour éviter de mélanger les données. Après sélection/création du projet dédié, il faudra appliquer le schéma, récupérer son URL et sa clé publishable, configurer les paramètres de build, puis vérifier Auth, RLS et les requêtes réelles.
