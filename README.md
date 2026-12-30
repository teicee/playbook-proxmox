# Ansible playbook : Installation et configuration de ProxmoxVE

Playbook pour configuration de base de ProxmoxVE chez teicee. Cela **n'inclut pas** la mise en place des réseaux.

## Pré-requis

- Avoir installé un hôte ProxmoxVE 7/8 ou une Debian 11/12
- Avoir accès en SSH aux serveurs à déployer
- Les réseaux (Admin, Ceph, Corosync, VMs) doivent être configurés **en version finale**
- Avoir ajouté les hôtes ProxmoxVE à configurer dans le fichier `hosts.ini`
	- section ';;;;; LICENCE'
		- Si l'hôte ProxmoxVE utilise le dépôt `no-subscription`, le placer dans le groupe `[pve_nosubscription]`
		- Si l'hôte ProxmoxVE utilise le dépôt `entreprise`, le placer dans le groupe `[pve_enterprise]`, et ajouter la clé de souscription à la variable `subscription_key`
	- section ';;;;; LOCATION'
		- correspond au lieu physique où sera situé l'hôte ProxmoxVE

**Note** Quoiqu'il arrive, un hôte **ne doit** être déclaré que dans **un seul** groupe de **chaque** section

- il est également possible d'utiliser le script d’extinction automatique selon l'état des onduleurs (interrogés en SNMP), pour chaque hôte la variable `onduleur_list` doit être définie comme suit (selon le modèle d'onduleur sur lesquels les hôtes sont branchés) :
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

### déploiement en mode Standalone

**Attention**. Cette ligne de commande permet de déployer **seulement des hôtes ProxmoxVE en mdoe standalone**. Si l'option `-l` pointe vers plusieurs hôtes, ils seront tous déployés indépendamment les uns des autres.

```
ansible-galaxy collection       install -r "./requirements.yml" --force
ansible-playbook -i hosts.ini -l <host> playbook.yml --ask-vault-pass
```

### déploiement en mode cluster

Ceci prendra tous les hôtes définis avec l'option `-l` et les associera **tous** au sein d'un même cluster.

1. regrouper les hôtes à mettre en cluster dans un groupe dans le fichier `hosts.ini` (en plus des groupes LOCATION et LICENCE)
1. créer un nouveau fichier dans le dossier `group_vars` avec comme nom le nom du nouveau groupe
1. renseigner les informations dans ce fichier (modèle `group_vars/cluster.dist`)
1. exécuter le playbook en précisant avec l'option `-l` le groupe créé précédemment
```
ansible-galaxy collection       install -r "./requirements.yml" --force
ansible-playbook -i hosts.ini -l cluster_test playbook.yml --ask-vault-pass --extra-vars "cluster=true"
```

## Sources

View [https://pve.proxmox.com/wiki/Install_Proxmox_VE_on_Debian_11_Bullseye]

View https://pve.proxmox.com/wiki/Install_Proxmox_VE_on_Debian_12_Bookworm
