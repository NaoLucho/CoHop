# Sitebuilder #

Site de base pour créer de nouveaux site.
Aujourd'hui utiliser les submodules pour les bundles:
Builder/FormBundle
Builder/PageBundle
Builder/ListBundle

Ce projet doit récupérer les évolutions communes des autres projets qui l'utilisent.

note: améliorer la gestion des bundles en utilisant packagist au lieu des submodules git.


Projet Co-Hop
git@github.com:NaoLucho/CoHop.git
https://github.com/NaoLucho/CoHop.git


Tuto installer un sitebuilder existant

Soit depuis git (mieux) soit depuis la copie du folder.
git clone https://github.com/NaoLucho/symf-builder2.git <SITENAME>
cd SITENAME
git submodule update --init
git config --global status.submoduleSummary true
Composer install (or update)
Créer parameter.yml si non existant, avec les configs db et site path project_name

¨Pour la base de donnée l’idéal est de récupérer un dump de la base en cours d’usage, sinon il faut la recréer:
bin/console doctrine:database:create
/usr/local/php7.2/bin/php bin/console d:s:u --dump-sql -f
bin/console fos:user:create admin l.w@gmail.com pass --super-admin
Manuellement dans l’admin: Group All avec Role_User
Fixtures: php bin/console importlog:csv initwebsite.csv dev


Pour CKEDITOR:

php bin/console ckeditor:install => Ne pas faire, écrase le vendor egeloen/ckeditor-bundle !
php bin/console assets:install


php bin/console assetic:dump => met à jour les JS et CSS

RUN project:
LOCAL: Lancer apache/php/base wampServer
 php bin/console server:run 

PROD:
check web/app.php
check parameters.yml



# DERNIERES PRATIQUES (AT)

/admin
admin f-D


CLOUD
ssh santheq@sshcloud.cluster024.hosting.ovh.net -p 42776
c-D


pwd
ls
cd cohop
#php bin/console cache:clear --no-warmup --env=prod
/usr/local/php7.2/bin/php bin/console cache:clear --no-warmup --env=prod

/usr/local/php7.2/bin/php bin/console fos:user:create admin louis.watrin@gmail.com pass
/usr/local/php7.2/bin/php bin/console fos:user:activate louis.watrin@gmail.com
/usr/local/php7.2/bin/php bin/console fos:user:promote louis.watrin@gmail.com --super
/usr/local/php7.2/bin/php bin/console fos:user:change-password admin pass

/usr/local/php7.2/bin/php bin/console ckeditor:install  (NE PAS FAIRE, CA ECRASE LE VENDOR egeloen/ckeditor-bundle)
/usr/local/php7.2/bin/php bin/console assets:install (Créer le web/bundle à partir de vendor)
/usr/local/php7.2/bin/php bin/console assets:install --symlink --env=prod --no-debug
/usr/local/php7.2/bin/php bin/console assetic:dump --env=prod --no-debug (met à jour les js/css dans web pour prod)
/usr/local/php7.2/bin/php bin/console cache:clear --no-warmup --env=prod (FONCTIONNE?)
/usr/local/php7.2/bin/php bin/console cache:clear --env=prod

Pour le lien CKEDITOR - SONATA MEDIA
Si ca ne fonctionne pas reprendre une version antérieur qui fonctionnait,  remplacer web/bundles/ivoryckeditor par sites/temp/web-bundle/ivoryckeditor

Sinon Remplacer le vendor: vendor/egeloen/ckeditor-bundle par sites/temp/ckeditor-bundle
Puis /usr/local/php7.2/bin/php bin/console assets:install qui met correctement le web/bundles/ivoryckeditor qui fonctionne
> OK POUR LA PROD

TRY TO FIX:
        "egeloen/ckeditor-bundle": "^6.0",
        TO
        "egeloen/ckeditor-bundle": "6.0.1",

COMPOSER UPDATE:
IF sonata NOT WORK old is OK:
sonata-project/admin-bundle (3.52.0 => 3.53.0)
sonata-project/user-bundle dev-master (f0f67e0 => 86c1ebc)


Erreur Forbidden admin prod lors d'édition de content
Pas de solution pour l'instant, utiliser l'ancien site accenttonique.funga.fr/admin en modifiant le .htaccess


RUN local:
Launch wampServer
 php bin/console server:run


DEBUG
ssh ou ftp => /var/log/prod/prod.log

DB phpmyadmin:
http://localhost/phpmyadmin/sql.php?server=1&db=cohop&table=app_content&pos=0
