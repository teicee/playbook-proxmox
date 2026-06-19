Le playbook possède les fonctionnalités suivantes :

* Mise en place des dépôts Proxmox en fonction de la souscription, avec mises à jour
* Mise en place de la souscription Proxmox si elle existe
* Suppresion de la bannière nosub de Proxmox si on est en communautaire
* Ajout d'une ISO debian12 et des iso virtio Windows
* Installation de Proxmox s'il n'est pas installés (si le playbook est lancé sur une debian par exemple)
* Mise en place des utilitaires RAID en fonction de la carte RAID
* Mise en place des scripts d'extinction en fonction de l'état des onduleurs
* Mise en cluster, installation et configuration de Ceph
* Mise en place des configuration LDAP (teicee uniquement)
* Mise en place des stockage réseau de teicee (NAS etc.) (teicee uniqument)
* Mise à jour du projet VMLIST pour centraliser des infos des VMs (teicee uniquement)
* Mise en place de ceph-dash sur le port 8443
	* utilisateur "root"; mot de passe écrit dans `/root/ceph-dash-root-passwd` de chaque proxmox
* Déploiement des utilitaire de diagnostique ceph