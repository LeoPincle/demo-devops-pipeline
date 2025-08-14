#!/usr/bin/env bash
set -euo pipefail

IMAGE_REF="$1" # e.g., ghcr.io/owner/repo/python-app:sha

echo "Loading image into kind: ${IMAGE_REF}"
# si la imagen ya está en GHCR, es más rápido: "kubectl set image" directo
# pero para runner sin acceso de red, kind load ayuda:
kind load docker-image "${IMAGE_REF}" --name "${CLUSTER_NAME:-devops-ci}"

echo "Applying manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl set image deployment/python-app python-app="${IMAGE_REF}" --record

echo "Waiting for rollout..."
kubectl rollout status deployment/python-app --timeout=120s

kubectl get pods -o wide
kubectl get svc app-service -o wide
