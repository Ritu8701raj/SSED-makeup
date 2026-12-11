# TaskFlow makeup examination practice

## Build and run locally

Run from the repository root with Docker and the Compose plugin. Copy
`.env.example` to `.env` and fill in `POSTGRES_PASSWORD`, `JWT_SECRET`, and your
`DOCKERHUB_USERNAME`. Generate separate values for the two secrets with
`openssl rand -hex 32`. Keep `.env` private.

```bash
docker compose up -d --build --wait
docker compose ps
docker compose images
curl -fsS http://localhost:3000/health
```

Open http://localhost:8080, register, sign in and create a task. The browser
calls Nginx on the same origin, and Nginx forwards API calls to the backend.

## Publish and deploy

Create public repositories named `frontend` and `backend` in Docker Hub.
Use Docker's interactive login and set your namespace in the shell.

```bash
docker login
export DOCKERHUB_USERNAME=your_actual_namespace
docker build -t "$DOCKERHUB_USERNAME/frontend:latest" frontend
docker build -t "$DOCKERHUB_USERNAME/backend:latest" backend
docker push "$DOCKERHUB_USERNAME/frontend:latest"
docker push "$DOCKERHUB_USERNAME/backend:latest"
docker compose down
docker compose -f docker-compose.deploy.yml up -d --wait
docker compose -f docker-compose.deploy.yml ps
curl -fsS http://localhost:8080/health
```

Open both Docker Hub repository pages and verify the `latest` tags. Open
http://localhost:8080 again and verify the deployed UI. Both Compose files use
the same project network and PostgreSQL named volume when run from this directory.
The deployment Compose file uses the repository's SQL file to initialize PostgreSQL
on first use. Keep the same database credentials for an existing volume.

## Prove persistence

```bash
bash scripts/persistence-test.sh -f docker-compose.deploy.yml
```

The script requires curl, jq and OpenSSL. It creates a task through the API,
queries its row in PostgreSQL before and after recreation, and prints the two
container IDs. Capture that output as evidence.

## Deploy to Minikube

Start Minikube and confirm that kubectl points to its context. Export the Docker
Hub namespace and read two new secrets interactively in Bash.

```bash
minikube start
kubectl config current-context
read -rsp 'PostgreSQL password: ' POSTGRES_PASSWORD; echo
read -rsp 'JWT signing secret: ' JWT_SECRET; echo
export POSTGRES_PASSWORD JWT_SECRET
bash scripts/deploy-k8s.sh
unset POSTGRES_PASSWORD JWT_SECRET
kubectl get pods
kubectl get svc
kubectl get pvc
minikube service frontend
```

The helper creates the Secret and the SQL ConfigMap, inserts your Docker Hub
namespace into the manifests in `k8s/`, and applies them to the current namespace.
The PostgreSQL claim requires a default storage class. To use kubectl instead of
the Minikube service helper, run `kubectl port-forward service/frontend 8081:80`
and open http://localhost:8081. Capture the UI with a successful task operation.

```bash
old_pod=$(kubectl get pod -l app=backend -o jsonpath='{.items[0].metadata.name}')
kubectl get pods -l app=backend
kubectl delete pod "$old_pod"
kubectl rollout status deployment/backend --timeout=180s
kubectl get pods -l app=backend
```

Capture the old and new pod names and the replacement's readiness.
