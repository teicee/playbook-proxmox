# Ansible platbook : Installation et configuration de Proxmox

Playbook pour configuration de base de Proxmox chez teicee. Cela **n'inclut pas** la mise en place des réseaux.

## Pré-requis

- Avoir installé un Proxmox 7/8 ou une Debian 11/12
- Avoir accès en SSH aux serveurs à déployer
- Les réseaux (Admin, Ceph, Corosync, VMs) doivent être configurés **en version finale**
- Avoir ajouté les hôtes proxmox à configurer dans hosts.ini
	- section ';;;;; LICENCE'
		- Si c'est un proxmox no-subscription, le mettre dans le groupe `[pve_nosubscription]`
		- Si c'est un proxmox entreprise, le mettre dans le groupe `[pve_enterprise]`, et ajouter la clé de souscription dans la variable "subscription_key"
	- section ';;;;; LOCATION'
		- Cela correspond au lieu physique où sera le proxmox		

**Note** Quoiqu'il arrive, votre host **doit** être déclaré dans **un seul** groupe de **chaque** section

- Si vous souhaitez déployer le script d'exctinction automatique selon l'état des onduleurs, pour chaque pve la variable "onduleur_list" doit être définie comme suit (selon les onduleurs sur lesquels les hotes sont branchés) :
	```
	onduleur_list:
	- name: onduleur1
		ip: 192.168.1.1
		oid_battery: "iso.3.6.1.2.1.33.1.2.4.0"
		oid_voltage: "iso.3.6.1.2.1.33.1.3.3.1.3.1"
		seuil: 30
		community: public
	- name: onduleur2
		ip: 192.168.1.2
		oid_battery: "iso.3.6.1.2.1.33.1.2.4.0"
		oid_voltage: "iso.3.6.1.2.1.33.1.3.3.1.3.1"
		seuil: 30
		community: public
	```

## Utilisation

### Je veux déployer des proxmox Standalone

**Attention**. Cette ligne de commande permet de déployer **seulement des proxmox standalone**. Si l'option `-l` pointe vers plusieurs hosts, ils seront tous déployés indépendamment les uns des autres.

```
ansible-galaxy collection       install -r "./requirements.yml" --force
ansible-playbook -i hosts.ini -l <host> playbook.yml --ask-vault-pass
```

### Je veux déployer un cluster


Ceci prendra tous les hosts définis dans l'option `-l` et les mettra **tous** en cluster.

1. Regrouper les hosts à mettre en cluster dans un groupe dans le fichier `hosts.ini` (en plus des LOCATION et LICENCE)
1. Créer un nouveau fichier dans le dossier `group_vars` avec comme nom le nom du nouveau groupe
1. renseigner les bonnes infos dans ce fichier (modèle `group_vars/cluster.dist`)
1. lancer le playbook en précisant avec l'option `-l` le groupe créé précédemment
```
ansible-galaxy collection       install -r "./requirements.yml" --force
ansible-playbook -i hosts.ini -l cluster_test playbook.yml --ask-vault-pass --extra-vars "cluster=true"
```

## Sources


View https://pve.proxmox.com/wiki/Install_Proxmox_VE_on_Debian_11_Bullseye

View https://pve.proxmox.com/wiki/Install_Proxmox_VE_on_Debian_12_Bookworm
