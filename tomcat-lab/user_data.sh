#!/bin/bash
set -euxo pipefail

dnf install -y tomcat9 tomcat9-webapps

systemctl enable --now tomcat9
