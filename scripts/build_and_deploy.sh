#!/bin/bash
set -e

CLUSTER_NAME="devops-demo"
IMAGE_NAME="my-python-app:1.0"
DEPLOYMENT_FILE=${DEPLOYMENT_FILE:-k8s/deployment-local.yaml}  # Por defecto local

kind delete cluster --name $CLUSTER_NAME
kind create cluster --name $CLUSTER_NAME --config k8s/kind-config.yaml

echo "📦 Construyendo imagen..."
docker build -t $IMAGE_NAME -f docker/Dockerfile .

echo "📤 Cargando imagen en kind..."
kind load docker-image $IMAGE_NAME --name $CLUSTER_NAME

echo "🚀 Aplicando manifests..."
kubectl apply -f $DEPLOYMENT_FILE
kubectl apply -f k8s/service.yaml

echo "✅ Despliegue completo"
kubectl get pods -o wide