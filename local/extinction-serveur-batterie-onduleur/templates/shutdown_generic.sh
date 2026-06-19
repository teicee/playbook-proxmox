#!/bin/sh
{% set sleep = 0 %}
{% set shutdown_path = "/usr/sbin/shutdown" %}

{% if server_type is not defined %}
	{% set server_type = "other" %}
{% endif %}

{% if ansible_facts['os_family'] == "FreeBSD" %}
	{% set shutdown_path = "/sbin/shutdown" %}
	{% set sleep = sleep_bsd %}
{% endif %}

{% if server_type == 'pve' %}
/usr/bin/pvesh create /nodes/{{ ansible_hostname }}/stopall

{% elif server_type == 'director' %}
# stopper tous les jobs
for job in $(sudo -u bacula bash -c "echo \"select jobid from job where jobstatus='R';\" | psql" | tail -n+3 | head -n-2 | cut -d' ' -f2); do
	echo "stop jobid=${job}" | /opt/bacula/bin/bconsolei;
done

sleep {{ timeout_stop_jobs }}

if test -f "/usr/sbin/mt"; then
	systemctl stop bacula-sd
	tape = $(grep -R "/dev/tape/by-id/scsi" /opt/bacula/etc/ | awk '{print $NF}' | sort -u)
	mt -f $tape offline
	mt -f $tape unload
fi


{% endif %}
{{ shutdown_path }} -h +{{ sleep }}
