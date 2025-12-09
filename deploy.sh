#!/bin/bash
set -e

echo "🔄 Pulling latest code from GitHub..."
git pull origin master

echo "🐳 Building Docker image..."
docker build -t anithalakshmikshmi/hello-k3s:latest ./hello-k3s

echo "📤 Pushing Docker image to DockerHub..."
docker push anithalakshmikshmi/hello-k3s:latest

echo "☸ Applying Kubernetes manifests..."
kubectl apply -f hello-k3s/k8s/

echo "🔁 Triggering ArgoCD sync..."
argocd app sync hello-k3s --grpc-web

echo "🎉 Deployment completed successfully!"
