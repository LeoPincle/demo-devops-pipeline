#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${NAMESPACE:-default}"

# Usamos port-forward para evitar problemas con NodePort en runners
kubectl -n "${NAMESPACE}" port-forward svc/app-service 5000:5000 >/tmp/pf.log 2>&1 &
PF_PID=$!

# Esperar a que el forward esté activo
for i in {1..20}; do
  if curl -sf http://127.0.0.1:5000/healthz >/dev/null; then
    break
  fi
  sleep 1
done

echo "Hitting root endpoint..."
RESP=$(curl -s http://127.0.0.1:5000/)
echo "Response: ${RESP}"

if [[ "${RESP}" != *"Hello from Kubernetes + kind!"* ]]; then
  echo "Unexpected response"; kill ${PF_PID} || true; exit 1
fi

echo "Metrics sample:"
curl -s http://127.0.0.1:5000/metrics | head -n 5 || true

kill ${PF_PID} || true
echo "Smoke test passed ✅"
