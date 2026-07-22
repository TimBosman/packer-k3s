#!/bin/sh
trap "clear; exec /bin/bash;" INT TERM

if ! curl --silent --fail --output /dev/null https://localhost:6443/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/ --cert /var/lib/rancher/k3s/server/tls/client-admin.crt --key /var/lib/rancher/k3s/server/tls/client-admin.key --cacert /var/lib/rancher/k3s/server/tls/server-ca.crt; then
  echo "Starting Kubernetes, this may take a minute or so"
  while ! curl --silent --fail --output /dev/null https://localhost:6443/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/ --cert /var/lib/rancher/k3s/server/tls/client-admin.crt --key /var/lib/rancher/k3s/server/tls/client-admin.key --cacert /var/lib/rancher/k3s/server/tls/server-ca.crt; do printf "." && sleep 1; done
  printf "done."
  echo ""
fi
clear
exec /bin/bash
