variables : 

cluster: true signifie que l'on va déployer plusieurs noeuds en même temps et les mettre en cluster. Cela permet d'adapter la variable run_once pour les tâches qui ne doivent pas être répétées pour les clusters

MAIN_LDAP_SERVER est définie en fonction de l'emplacement physique du proxmox qui est déployé.

idem pour SECOND_LDAP_SERVER


Les groupes d'hotes permettent de définir

* Où est physiquement le proxmox
* Si le proxmox est un proxmox teicee ou client

Si le proxmox n'est pas dans le groupe `location_client`, les tâches spécifiques à teicee seront appliquées.
