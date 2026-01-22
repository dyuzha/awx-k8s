#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="awx"

kubectl create ns $NAMESPACE || true

# AWX admin password
kubectl create secret generic awx-admin-password \
  -n $NAMESPACE \
  --from-literal=password='StrongProdPassword' \
  --dry-run=client -o yaml | kubectl apply -f -

# Postgres configuration
kubectl create secret generic awx-postgres-configuration \
  -n $NAMESPACE \
  --from-literal=host='postgres.example.com' \
  --from-literal=port='5432' \
  --from-literal=database='awx' \
  --from-literal=username='awx' \
  --from-literal=password='PostgresPassword' \
  --from-literal=sslmode='prefer' \
  --dry-run=client -o yaml | kubectl apply -f -
