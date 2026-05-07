#!/bin/bash
set -e

echo "📁 Creating namespace..."
kubectl apply -f kubernetes/namespace.yaml

echo "🗄️ Deploying MongoDB..."
kubectl apply -f kubernetes/mongodb/

echo "⚙️ Deploying Backend..."
kubectl apply -f kubernetes/backend/

echo "🌐 Applying Ingress..."
kubectl apply -f kubernetes/ingress.yaml

echo "⏳ Waiting for pods..."
kubectl get pods -n muchtodo -w
