# Ma Petite École — Lucia

Application Android privée pour accompagner Lucia (4 ans, bientôt 5) dans ses apprentissages à la maison.

## Fonctionnalités actuelles

- Catalogue embarqué de 24 activités et 72 questions en français.
- Découverte des couleurs, des nombres, des formes, des lettres, du corps, des animaux, des fruits, de l'hygiène et des suites logiques.
- Exercices courts avec correction immédiate et récompense en étoiles.
- Lecture des consignes par la synthèse vocale française disponible sur Android.
- Suivi local des activités terminées et du meilleur nombre d'étoiles.
- Espace parent avec bilan, export et restauration des progrès.

## Hors ligne et sans frais récurrents

L'application n'utilise ni compte, ni serveur, ni publicité, ni API payante, ni abonnement. Les activités sont intégrées à l'APK et les progrès restent dans le stockage privé de l'application.

La voix dépend du moteur de synthèse installé sur le téléphone et de la disponibilité de la voix française.

## Sauvegarder les progrès

Dans l'espace parent :
1. Appuyer sur **Exporter** pour copier la sauvegarde JSON dans le presse-papiers.
2. Coller le texte dans un fichier privé (par exemple un fichier texte conservé sur un ordinateur ou un support personnel).
3. Pour restaurer, copier intégralement le JSON sauvegardé puis appuyer sur **Restaurer** dans l'application.

La restauration remplace la progression locale actuelle. Exportez-la d'abord si vous souhaitez la conserver. La sauvegarde ne quitte pas le téléphone tant que l'adulte ne la copie ou ne la partage pas volontairement.

## Développement

Prérequis : Flutter stable et Android SDK.

```bash
flutter pub get
flutter analyze --fatal-warnings
flutter test --reporter expanded
flutter run
flutter build apk --debug
```

La CI GitHub exécute l'analyse, les tests et la compilation d'un APK debug. Une compilation réussie ne remplace pas les essais sur le téléphone réel.

## Protection et limites

- Aucun profil public ni collecte distante de données enfant.
- Aucun identifiant, mot de passe ou secret à ajouter au dépôt.
- La désinstallation de l'application peut supprimer les progrès locaux : conservez une sauvegarde.
- Les activités doivent être accompagnées par un adulte et adaptées au rythme de l'enfant.

## Illustrations, audio et graphisme

- Les 36 questions du catalogue disposent d'illustrations vectorielles originales embarquées dans l'application ; elles s'affichent sans connexion et ne dépendent pas d'images distantes.
- Les consignes sont lues automatiquement à l'ouverture de chaque question. La voix encourage Lucia après chaque réponse et annonce la fin de l'activité. La disponibilité de la voix française dépend du moteur de synthèse vocale Android installé.
- L'atelier « Je trace avec mon doigt » propose des lignes verticales, horizontales et obliques, vagues, zigzags, ronds, ponts, la lettre A et le chiffre 1.
- Les crédits et précisions de licence sont accessibles depuis l'espace parent.

## Références pédagogiques et droits

Le contenu est aligné sur les compétences de Maternelle 2 du programme béninois. Le Livret 2 IFADEM Maternelle (2e édition, 2023) est publié sous CC BY-SA 4.0 ; les adaptations doivent conserver l'attribution et la même licence. Les exercices de graphisme de l'application sont des créations originales inspirées de ses ateliers. Les fiches Papilumo et les pages du cahier MEMP ne sont pas reproduites sans autorisation ou licence de redistribution établie.
