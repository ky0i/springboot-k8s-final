#!/usr/bin/env bash
set -e

echo "=== Starting Complete Kubernetes & DevOps Deployment ==="

echo "1. Applying Persistent Volume and PVC..."
kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml

echo "2. Applying MySQL ConfigMap and Deployment..."
kubectl apply -f mysql-configmap.yaml
kubectl apply -f mysql-deployment.yaml

echo "3. Applying CI/CD Services (Jenkins & Nexus)..."
kubectl apply -f jenkins-deployment.yaml
kubectl apply -f nexus-deployment.yaml

echo "4. Building WebApp Container Image..."
minikube image build -t springboot-helloworld:latest .

echo "5. Applying WebApp Deployment and Service..."
kubectl apply -f webapp-deployment.yaml
kubectl apply -f service.yaml

echo "6. Waiting for Pods to be Ready..."
kubectl rollout status deployment/mysql-deployment --timeout=120s
kubectl rollout status deployment/webapp-deployment --timeout=120s

echo "=== Deployment Status Summary ==="
kubectl get pv,pvc
kubectl get pods,svc -o wide

echo "=== All Services Successfully Deployed! ==="