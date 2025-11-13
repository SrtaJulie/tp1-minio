**README.md – TP Cloud 1 : Introduction à OpenTofu et MinIO**

Travail réalisé en local (Windows 11)

### Objectifs du TP

Créer une infrastructure locale avec :

* Un bucket MinIO géré via OpenTofu (IaC)
* Le déploiement automatique de fichiers web (`index.html`, `style.css`)
* La vérification de la console MinIO
* L’utilisation de variables et outputs


## ÉTAPE 1 : Installation des outils


- OpenTofu : via `winget install --exact --id=OpenTofu.Tofu`
- MinIO : téléchargement manuel du binaire `minio.exe`

→ Tout installé manuellement, test fait avec `tofu -version` et lancement de `minio server`.


## ÉTAPE 2 : Création d’un bucket basique via OpenTofu

* Création du fichier `main.tf`
* Bucket nommé `tp1-cloud-bucket`
* ACL : `private`

Fonctionnel, visible dans la console MinIO à l’adresse :
`http://localhost:9001`

Commandes utilisées :
```bash
tofu init
tofu plan
tofu apply
```

## ÉTAPE 3 : Évolution en "site web"

Changements :

* Nouveau bucket : `webbucket`
* Ajout de `index.html` et `style.css`
* ACL : `public` (logique pour un site statique)

Difficultés rencontrée :
Le provider MinIO (`v3.11.4`) ne supporte pas les exemples de la consigne (certains types comme `minio_s3_bucket_object` n’existent pas).

Solution : passer par `minio_s3_object` avec les bons champs (`source`, `object_name`, `bucket_name`).


## ÉTAPE 4 : Variables & Outputs

Création de `variables.tf` pour :

* `minio_server`
* `minio_user`
* `minio_password`
* `bucket_name`

Création de `outputs.tf` pour :

* Afficher le nom du bucket
* Afficher le nom du fichier HTML uploadé

Résultat : configuration plus propre et réutilisable


## ÉTAPE 5 : Sécurité (ACL)

* Le bucket est public **volontairement** car il sert à héberger un site statique
* Aucun fichier sensible
* Si besoin, on créerait un second bucket `private` pour isoler les données critiques



## Capture d’écran

![alt text](./assets/image.png)

Capture prise depuis la console MinIO montrant :

* Le bucket `webbucket`
* Les fichiers `index.html` et `style.css` présents