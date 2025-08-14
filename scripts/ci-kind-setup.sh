#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${CLUSTER_NAME:-devops-ci}"
KIND_CONFIG="${KIND_CONFIG:-k8s/kind-config.yaml}"

echo "Creating kind cluster: ${CLUSTER_NAME}"
kind create cluster --name "${CLUSTER_NAME}" --config "${KIND_CONFIG}"

echo "Cluster info:"
kubectl cluster-info
