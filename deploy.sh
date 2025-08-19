#!/bin/bash

set -e

echo "⛴️ Ativando Docker no Minikube..."
eval $(minikube docker-env)

echo "🐳 Buildando imagem Go local..."
docker build -t hello-api:local .

echo "📦 Aplicando deployment e service..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "🌐 Acessando a API no navegador..."
minikube service hello-api-service
