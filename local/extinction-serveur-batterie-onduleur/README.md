# Ansible Role - Extinction Serveur Batterie Onduleur

Ce role déploie un script qui permet de checker en SNMP l'état de l'onduleur (Batterie, voltage en entrée etc.) et d'éteindre les serveurs en conséquence


## Utilisation

Dans votre playbook, il vous faut une variable "onduleur_list" qui va répertorier le ou  les onduleurs sur lesquels sont branchés vos serveurs, avec leurs caractéristiques
Attention, si certains de vos serveurs sont branchés sur d'autres onduleurs, il leur faudra une variable onduleur_list spécifique à leur cas
```
timeout_stop_jobs: 60
sleep_bsd: 10
onduleur_list:
  - name: onduleur1
    ip: 192.168.1.1
    oid_battery: "iso.3.6.1.2.1.33.1.2.4.0"
    oid_voltage: "iso.3.6.1.2.1.33.1.3.3.1.3.1"
    seuil: 80
    community: public
  - name: onduleur2
    ip: 192.168.1.2
    oid_battery: "iso.3.6.1.2.1.33.1.2.4.0"
    oid_voltage: "iso.3.6.1.2.1.33.1.3.3.1.3.1"
    seuil: 80
    community: public

```
**Note** : par défaut la variable onduleur_list n'existe pas, ce qui vous permet dans votre playbook de faire une condition `isdefined` pour l'exécution du role

Mettre les hosts dans le hosts.ini en spécifiant la variable `server_type` (pve pour un proxmox, director pour un dir bacula)
```
mercure server_type=pve
uranus server_type=pve
bunny server_type=director
```

## Périmètre

Actuellement le role gère :
* Le fait qu'un serveur soit branché sur 1, 2 ou + d'onduleurs
* des seuils différents pour chaque onduleur
* des oid différents pour chaque onduleurs
