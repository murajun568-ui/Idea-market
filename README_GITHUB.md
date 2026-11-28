# IDEA MARKET — dépôt GitHub

## Contenu
- `index.html` : interface de départ et formulaires de comptes.
- `supabase-config.js` : configuration publique à compléter.
- `schema.sql` : création de la table des profils et politiques RLS.
- `README.txt` : instructions de configuration Supabase.

## Déposer le projet sur GitHub
1. Téléchargez et décompressez ce ZIP.
2. Connectez-vous à https://github.com/ et créez un nouveau dépôt nommé `idea-market`.
3. Choisissez un dépôt privé pendant le développement.
4. Dans le dépôt, utilisez **Add file > Upload files**.
5. Glissez-déposez tous les fichiers et dossiers décompressés (pas le dossier ZIP).
6. Cliquez sur **Commit changes**.

## Mise en ligne
Pour publier un site statique : ouvrez **Settings > Pages**, choisissez la branche `main` et le dossier `/ (root)`, puis enregistrez. Si le projet utilise Supabase, ajoutez ensuite l'URL GitHub Pages dans les URL autorisées de Supabase.

## Configuration Supabase
Remplacez les valeurs fictives de `supabase-config.js` par l'URL du projet et la clé publique `anon`/publishable de Supabase. Exécutez `schema.sql` dans **Supabase > SQL Editor**.

## Sécurité et limites
Ne mettez jamais une clé `service_role`, un mot de passe, ni un secret dans GitHub. La clé publique ne doit être utilisée qu'avec des politiques RLS activées et vérifiées. Les paiements, abonnements, publications réelles, téléchargements et outils d'administration ne sont pas encore développés. Avant d'accepter des paiements ou d'ouvrir le site au public, faites vérifier la sécurité, les règles de confidentialité et les obligations légales applicables.
