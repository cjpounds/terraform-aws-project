#!/bin/bash
set -euxo pipefail

dnf install -y tomcat9 tomcat-webapps


#The service name can differ between package versions, so fine it
SVC=$(systemctl list-unit-files --type=service | awk '/^tomcat[0-9]*\.service/ {print $1; exit}')
systemctl enable --now "$SVC"
