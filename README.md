Here is the revised examination paper with **all marks-related references, CI/CD requirements, GitHub Secrets, GitHub Actions and Pull Request submission removed**. The examination now focuses exclusively on Docker, Docker Compose, Docker Hub, persistence and Kubernetes.

# Makeup Examination – Software Engineering and DevOps

**Topics:** Docker, Docker Compose, Docker Hub and Kubernetes

| Particular      | Details                         |
| --------------- | ------------------------------- |
| Subject         | Software Engineering and DevOps |
| Examination     | Makeup Examination              |
| Submission Mode | PDF on Moodle                   |

---

## 1. Problem Statement

You are given a full-stack application consisting of a frontend, backend, PostgreSQL and Redis.

Your task is to containerize the application using Docker, run it using Docker Compose, publish the Docker images to Docker Hub, and deploy the application on a local Kubernetes cluster.

Implement the complete solution independently. You may be asked to explain your implementation during the viva.

---

## 2. Setup

1. Fork the examination repository into your GitHub account.
2. Clone your fork and perform all your work in it.

```
git clone https://github.com/jermgaming/SSED-makeup
cd SSED-makeup
```

---

## 3. Tasks

### Task 1: Dockerfiles

Create one Dockerfile each for the frontend and backend.

**Backend:**

- Use a Node.js base image.
- Install dependencies.
- Copy the application source code.
- Expose the backend port.
- Configure the container to start the backend server.

**Frontend:**

- Implement a multi-stage Docker build.
- Use a Node.js image to build the frontend application.
- Use Nginx to serve the production build.
- Expose the frontend port.

**Deliverable:** Two working Dockerfiles.

### Task 2: Docker Compose

Create a `docker-compose.yml` file that runs the following four services:

- Frontend
- Backend
- PostgreSQL
- Redis

Your Docker Compose configuration must include:

1. A custom Docker network used by all services.
2. A named volume for PostgreSQL data.
3. A health check for PostgreSQL.
4. Backend connectivity to PostgreSQL and Redis using their service names instead of `localhost`.
5. Environment variables for the database name, username and password.
6. `depends_on` so that the backend starts after PostgreSQL becomes healthy.

Run the application using:

```
docker compose up -d --build
```

Verify that the frontend opens in the browser and the backend responds successfully.

**Deliverable:** A working `docker-compose.yml` file.

### Task 3: Docker Hub

1. Create two repositories on Docker Hub:
   - frontend
   - backend
2. Build and tag the images using the following naming convention:

```
YOUR_DOCKERHUB_USERNAME/frontend:latest
YOUR_DOCKERHUB_USERNAME/backend:latest
```

3. Push both images to Docker Hub.
4. Verify that both images are visible in your Docker Hub account.

**Deliverable:** Two successfully published Docker images.

### Task 4: Deployment Using Published Images

Create a file named `docker-compose.deploy.yml` that runs the application using your published Docker Hub images.

Requirements:

- Use the `latest` tag of your frontend and backend images.
- Do not use `build:` for the frontend and backend services.
- Use official PostgreSQL and Redis images.
- Retain the custom Docker network.
- Retain the named PostgreSQL volume.

Run the application using:

```
docker compose -f docker-compose.deploy.yml up -d
```

Verify that all services are running and the application is accessible.

**Deliverable:** A working `docker-compose.deploy.yml` file.

### Task 5: PostgreSQL Data Persistence

Demonstrate that PostgreSQL data is not lost when the container is recreated.

Perform the following steps:

1. Add some data to the application.
2. Verify that the data is stored in PostgreSQL.
3. Stop and remove the PostgreSQL container.
4. Recreate the PostgreSQL container using Docker Compose.
5. Verify that the previously stored data is still available.

Capture terminal output or screenshots as proof.

**Deliverable:** Screenshots demonstrating successful PostgreSQL data persistence.

### Task 6: Kubernetes Deployment

Deploy the application on a local Kubernetes cluster using Minikube or kind.

Use the Docker Hub images published in Task 3.

Create a folder named `k8s/` containing YAML configuration files for the following resources:

**1. Backend**

- Create a Deployment with one replica using your published backend image.
- Create a ClusterIP Service.

**2. Frontend**

- Create a Deployment with one replica using your published frontend image.
- Create a NodePort Service to access the application through a browser.

**3. PostgreSQL and Redis**

- Create one Deployment and one ClusterIP Service for PostgreSQL.
- Create one Deployment and one ClusterIP Service for Redis.
- Use the official PostgreSQL and Redis images.

**4. Kubernetes Secret**

- Create a Secret to store the PostgreSQL password.
- Use the Secret in both PostgreSQL and backend Deployments.

Apply the Kubernetes configuration files:

```
kubectl apply -f k8s/
```

Verify the deployment:

```
kubectl get pods
kubectl get svc
```

Complete the following checks:

1. Verify that all pods reach the `Running` status.
2. Open the frontend in the browser using:

```
minikube service frontend
```

Alternatively, use `kubectl port-forward`.

3. Delete the backend pod:

```
kubectl delete pod <pod-name>
```

4. Verify that Kubernetes automatically creates a replacement pod.

**Deliverable:** The complete `k8s/` folder and screenshots of the Kubernetes deployment and verification commands.

---

## 4. PDF Documentation

**Filename:** `ROLL_NUMBER_STUDENT_NAME_SET3.pdf`

The PDF must contain the following sections:

### A. Student Details

- Student Name
- Roll Number
- Section
- GitHub Username
- Docker Hub Username

### B. Important Links

- GitHub fork repository URL
- Docker Hub frontend image URL
- Docker Hub backend image URL

### C. Screenshots

Include genuine screenshots of the following:

1. Frontend and backend Docker images built successfully.
2. Docker Compose services running (`docker compose ps`).
3. Application working in the browser.
4. Docker Hub repositories showing the published frontend and backend images.
5. Application deployed using `docker-compose.deploy.yml`.
6. PostgreSQL data persistence verification.
7. Kubernetes pods running (`kubectl get pods`).
8. Kubernetes services running (`kubectl get svc`).
9. Application opened in the browser through Kubernetes.
10. New backend pod created automatically after deleting the existing backend pod.

### D. Declaration

"I hereby declare that the submitted implementation has been completed by me and the screenshots represent my actual work."

Upload the completed PDF to Moodle.

---

## 5. Important Instructions

1. Work independently using your own GitHub and Docker Hub accounts.
2. Do not hardcode passwords or access tokens in the repository.
3. Do not share your access tokens with anyone.
4. All screenshots must represent your actual implementation.
5. Ensure that your application works before submitting the PDF.
6. Be prepared to explain the following concepts during the viva:
   - Dockerfiles and Docker images.
   - Multi-stage Docker builds.
   - Docker Compose services and networking.
   - Named volumes and data persistence.
   - Docker Hub image publishing.
   - Kubernetes Deployments and Services.
   - Kubernetes Secrets.
   - Pod recreation and self-healing.

---

## 6. Final Checklist

- Repository forked and cloned.
- Frontend Dockerfile created.
- Backend Dockerfile created.
- `docker-compose.yml` created and working.
- Custom Docker network configured.
- PostgreSQL named volume configured.
- PostgreSQL health check configured.
- Frontend and backend images published to Docker Hub.
- `docker-compose.deploy.yml` created and tested.
- PostgreSQL data persistence verified.
- Kubernetes YAML files created inside `k8s/`.
- All Kubernetes pods running.
- Frontend accessible through Kubernetes.
- Backend pod recreation verified.
- PDF documentation completed and uploaded to Moodle.

**Good Luck!**