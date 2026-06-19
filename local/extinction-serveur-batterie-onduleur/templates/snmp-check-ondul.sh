#!/bin/sh

set -e

{% if ansible_facts['os_family'] == "FreeBSD" %}
PATH=$PATH:/usr/local/bin/
/bin/date '+%Y-%m-%d %H:%M:%S'
{% endif %}

snmp_battery() {
	OND=$1
	OID=$2
	COMMU=$3
	snmpget -v1 -c ${COMMU} ${OND} ${OID} | grep -o '[^ ]*$'
}

snmp_voltage() {
	OND=$1
	OID=$2
	COMMU=$3
	snmpget -v1 -c ${COMMU} ${OND} ${OID} | grep -o '[^ ]*$'
}

alimentation_ok() {
	echo "Au moins un onduleur est alimenté"
	exit 0
}

batterie_ok() {
	echo "Coupure générale, mais au moins un onduleur dépasse le seuil critique"
	exit 0
}

extinction() {
	echo "Les batteries en dessous du seuil, extinction du serveur en cours"
	/opt/shutdown
}



# On vérifie si au moins un onduleur est alimenté
{% for onduleur in onduleur_list %}
## Check du voltage de l'onduleur {{ onduleur.name }}
VOLTAGE=$(snmp_voltage {{ onduleur.ip }} {{ onduleur.oid_voltage }} {{ onduleur.community }});
echo "Tension {{ onduleur.name }}: ${VOLTAGE}"
if [ ${VOLTAGE} -ne 0 ]; then
	alimentation_ok; # au moins un onduleur reçoit du jus
fi

{% endfor%}

## À partir d'ici, toutes les alimentations sont coupées

# On vérifie si au moins une batterie a une charge suffisante
{% for onduleur in onduleur_list %}
## Check de la batterie de l'onduleur {{ onduleur.name }}
BATTERY=$(snmp_battery {{ onduleur.ip }} {{ onduleur.oid_battery }} {{ onduleur.community }});
echo "Batterie {{ onduleur.name }}: ${BATTERY} / Seuil: {{ onduleur.seuil }}"
if [ ${BATTERY} -ge {{ onduleur.seuil }} ]; then
	batterie_ok; # au moins un onduleur tiens encore la charge
fi

{% endfor %}

# plus de courant, les batteries en dessous du seuil
extinction;
