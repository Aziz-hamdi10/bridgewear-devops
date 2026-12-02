# Bridgewear Helm chart

Run from projetdev. Prerequisites: Helm, Minikube, Traefik CRDs and controller, metrics-server, local images (frontend built with API_URL=/api).

## Existing cluster

Default values reuse backend-secret and mongodb-pvc outside Helm. Back up MongoDB before adoption. Compare the rendered chart with the current manifests, especially StatefulSet immutable fields, selectors, volumes, image tags, env variables and storage. Do not delete the PVC or use force replacement. Adjust templates to preserve existing settings. No health probes included.

```cmd
helm lint helm/bridgewear
helm template bridgewear helm/bridgewear -n bridgewear -f helm/bridgewear/values-dev.yaml > rendered.yaml
kubectl diff -f rendered.yaml
kubectl get secret backend-secret -n bridgewear
kubectl get pvc mongodb-pvc -n bridgewear
helm upgrade --install bridgewear helm/bridgewear -n bridgewear -f helm/bridgewear/values-dev.yaml --take-ownership --dry-run=server
```

After reviewing the diff and dry run, remove --dry-run=server to adopt resources. Do not use uninstall to undo initial adoption: it can delete adopted workloads. PVC and secret are not adopted with the defaults.

## New namespace (optional isolated test)

Create external secret with a strong random JWT secret (do not commit it), then install with mongodb.persistence.create=true. Use a distinct ingress.host or disable ingress to avoid overlapping routes. Example without ingress:

```cmd
kubectl create namespace bridgewear-test
kubectl create secret generic backend-secret -n bridgewear-test --from-literal=MONGO_URI=mongodb://mongodb:27017/bridgewear --from-literal=JWT_SECRET=REPLACE_WITH_RANDOM_SECRET
helm upgrade --install bridgewear-test helm/bridgewear -n bridgewear-test --set mongodb.persistence.create=true --set ingress.enabled=false
```

Production values are illustrative only, not production-ready. MongoDB is unauthenticated by default; uploads are not shared. No registry credentials or TLS are configured. A single release per namespace is assumed. The chart uses fixed resource names for compatibility with existing manifests. 
