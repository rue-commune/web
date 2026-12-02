# Rue Commune — site de lancement

Site de l'association Rue Commune, généré avec [Hugo](https://gohugo.io/) et
publié sur Cloudflare Pages.

Les documents de gouvernance (statuts, règlement intérieur, ordres du jour et
procès-verbaux du CA) proviennent du dépôt
[rue-commune/gouvernance](https://github.com/rue-commune/gouvernance), inclus
comme sous-module dans `gouvernance/`.

## Aperçu local

```sh
git submodule update --init --remote
bin/hugo server
```

Puis ouvrir <http://localhost:1313>.

Avec Docker, sans rien installer sur l'hôte (le sous-module doit être
initialisé) :

```sh
./docker/docker-manage.sh run    # serveur de développement, port 1313 (ou HUGO_PORT)
./docker/docker-manage.sh test   # build complet, en échec au moindre avertissement
```

`bin/hugo` télécharge au premier lancement la version de Hugo fixée dans le
script (vérifiée par SHA-256) et la garde dans `.cache/`. Inutile d'installer
Hugo ; pour changer de version, modifier `bin/hugo`.

## Logo

Le logo de l'association est disponible à l'adresse stable
<https://rue-commune.org/logo.jpg>, publiée depuis `static/logo.jpg`.
Pour le mettre à jour, remplacer ce fichier en conservant son nom et son
format JPEG. Sur Cloudflare Pages, sa durée de cache est d'une heure.
La page d'accueil le déclare aussi dans les données structurées
`NGO`, sous-type d'`Organization` (propriété `logo`). Ces données incluent
aussi la description de la page, l'adresse, le contact et le numéro RNA
publiés dans les mentions légales, les profils sociaux du pied de page et
le territoire d'action (Nantes Métropole).

## Publier une réunion du CA

Dans le dépôt `gouvernance`, ajouter `CA/AAAAMMJJ-odj.md` (ordre du jour) ou
`CA/AAAAMMJJ-pv.md` (procès-verbal), puis pousser sur `main`. La page
Gouvernance affiche une ligne par date, avec un lien vers chaque document
présent.

## Déploiement Cloudflare Pages

- Framework preset : `None`
- Build command : `./build.sh`
- Build output directory : `public`
- Deploy hook : son URL est enregistrée comme secret `CF_PAGES_DEPLOY_HOOK`
  du dépôt `gouvernance`, qui relance ainsi le build à chaque push sur `main`.

`build.sh` récupère la dernière version de `main` du dépôt `gouvernance`, puis
lance `bin/hugo` : la version de Hugo est la même en local et sur Cloudflare.
Les fichiers `static/_headers` et `static/_redirects` sont pris en charge par
Cloudflare Pages.
