#!/usr/bin/env bash
# Pins version.txt into both apps: ConfigMap page + pod annotation (rolls pods).
set -euo pipefail
v="$(cat version.txt)"
for d in k8s k8s-manual; do
  n=$([ "$d" = k8s ] && echo e2e-app || echo e2e-manual)
  html="$(sed "s/VERSION/$v/" "$d/index.html.tpl")"
  {
    echo "apiVersion: v1"; echo "kind: ConfigMap"
    echo "metadata:"; echo "  name: $n-html"
    echo "data:"; echo "  index.html: |"; echo "    $html"
  } > "$d/configmap.yaml"
  sed -i.bak -E "s|(e2e/version: )\"[^\"]*\"|\1\"$v\"|" "$d/deployment.yaml" && rm -f "$d/deployment.yaml.bak"
done
