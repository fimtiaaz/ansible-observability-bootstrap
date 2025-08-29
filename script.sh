#!/bin/bash

mkdir -p ansible && cd ansible

# Root files
touch ansible.cfg hosts.ini README.md

# group_vars
mkdir -p group_vars && touch group_vars/all.yml

# playbooks
mkdir -p playbooks && touch playbooks/{site.yml,verify.yml,ping.yml}

# common role
mkdir -p roles/common/{tasks,handlers,templates}
touch roles/common/tasks/main.yml
touch roles/common/handlers/main.yml
touch roles/common/templates/99-hardening.conf.j2

# users role
mkdir -p roles/users/tasks
touch roles/users/tasks/main.yml

# docker role
mkdir -p roles/docker/{tasks,handlers,templates}
touch roles/docker/tasks/main.yml
touch roles/docker/handlers/main.yml
touch roles/docker/templates/daemon.json.j2

# node_exporter role
mkdir -p roles/node_exporter/{defaults,tasks,handlers,templates}
touch roles/node_exporter/defaults/main.yml
touch roles/node_exporter/tasks/main.yml
touch roles/node_exporter/handlers/main.yml
touch roles/node_exporter/templates/node_exporter.service.j2

# firewall role
mkdir -p roles/firewall/tasks
touch roles/firewall/tasks/main.yml

