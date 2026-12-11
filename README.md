# Mid-Semester Examination – Software Engineering and DevOps

**Topics:** Docker, Docker Compose, Docker Hub, Kubernetes and CI/CD

| Particular | Details |
| --- | --- |
| Subject | Software Engineering and DevOps |
| Examination | Makeup Exam
| Submission Mode | PDF on Moodle |

---

## 1. Problem Statement

You are given a full-stack application (frontend, backend, PostgreSQL and Redis). Containerize it using Docker, run it using Docker Compose, publish the images to Docker Hub, deploy the application on a local Kubernetes cluster, and automate the image publishing using GitHub Actions.

Implement the solution on your own. You may be asked to explain it in the viva.

---

## 2. Setup

1. Fork the examination repository into your GitHub account.
2. Clone your fork and do all work in it.

```bash
git clone https://github.com/jermgaming/SSED-makeup
cd SSED-makeup
```

---

## 3. Tasks

### Task 1: Dockerfiles

Create one Dockerfile each for the frontend and the backend.

- **Backend:** Use a Node.js base image, install dependencies, copy the source code, expose the backend port and start the server.
- **Frontend:** Use a multi-stage build. Build the app with a Node.js image, then serve the build output using Nginx. Expose the frontend port.

**Deliverable:** Two working Dockerfiles.

### Task 2: Docker Compose

Create a `docker-compose.yml` file that runs the following four services:

- Frontend
- Backend
- PostgreSQL
- Redis

Your file must include:

1. A custom Docker network used by all services.
2. A named volume for PostgreSQL data.
3. A health check for PostgreSQL.
4. The backend connecting to PostgreSQL and Redis using their **service names** (not `localhost`).
5. Environment variables for the database name, user and password.
6. `depends_on` so that the backend starts after PostgreSQL is healthy.

Run the application using:

```bash
docker compose up -d --build
```

Verify that the frontend opens in the browser and the backend responds.

### Task 3: Docker Hub

1. Create a repository for each image on Docker Hub.
2. Build and tag the images:

```text
YOUR_DOCKERHUB_USERNAME/frontend:latest
YOUR_DOCKERHUB_USERNAME/backend:latest
```

3. Push both images to Docker Hub.
4. Confirm that both images are visible in your Docker Hub account.

### Task 4: Deployment Using Published Images

Create a file named `docker-compose.deploy.yml` that runs the application using your Docker Hub images.

- Use the `latest` tag of your frontend and backend images.
- Do **not** use `build:` for the frontend and backend.
- Use the official PostgreSQL and Redis images.
- Keep the custom network and the PostgreSQL named volume.

Run it using:

```bash
docker compose -f docker-compose.deploy.yml up -d
```

### Task 5: Persistence Check (10 Marks)

Show that PostgreSQL data is not lost:

1. Add some data using the application.
2. Remove the PostgreSQL container and create it again.
3. Show that the data is still present.

Capture terminal output or a screenshot as proof.

**Required GitHub Secrets** (Settings → Secrets and variables → Actions):

| Secret Name | Description |
| --- | --- |
| `DOCKERHUB_USERNAME` | Your Docker Hub username |
| `DOCKERHUB_TOKEN` | Your Docker Hub access token |

Do not write passwords or tokens directly in any file.

### Task 6: Kubernetes Deployment

Deploy the application on a local Kubernetes cluster (Minikube or kind) using the Docker Hub images from Task 3. Create a folder named `k8s/` containing YAML files for the following:

1. **Backend:** a Deployment with 1 replica using your backend image, and a ClusterIP Service.
2. **Frontend:** a Deployment with 1 replica using your frontend image, and a NodePort Service so it can be opened in the browser.
3. **PostgreSQL and Redis:** one Deployment and one ClusterIP Service for each, using the official images.
4. A **Secret** that stores the PostgreSQL password, used by the PostgreSQL and backend Deployments.

Apply the files and check the result:

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get svc
```

Then complete these checks:

1. All pods show the status `Running`.
2. Open the frontend in the browser using `minikube service frontend` (or `kubectl port-forward`).
3. Delete the backend pod using `kubectl delete pod <pod-name>` and show that Kubernetes creates a new one automatically.

**Deliverable:** The `k8s/` folder and the terminal output of the commands above.

---

## 4. Pull Request Submission

1. Commit and push all your changes to your fork.
2. Create a Pull Request from your fork to the original repository (`main` branch).
3. Use this Pull Request title format:

```text
DOCKER-SET-3 | ROLL-NUMBER | STUDENT-NAME | SECTION
```

**Example:** `DOCKER-SET-3 | 123456 | Rahul Sharma | AIML-A`

---

## 5. PDF Documentation

**Filename:** `ROLL_NUMBER_STUDENT_NAME_SET3.pdf`

The PDF must contain:

**A. Student details:** Name, Roll Number, Section, GitHub Username, Docker Hub Username.

**B. Links:** GitHub fork URL, Pull Request URL, Docker Hub frontend image URL, Docker Hub backend image URL, GitHub Actions run URL.

**C. Screenshots:**

1. Docker images built.
2. Docker Compose services running (`docker compose ps`).
3. Application working in the browser.
4. Docker Hub repositories showing the pushed images.
5. Deployment using `docker-compose.deploy.yml`.
6. PostgreSQL data persistence proof.
7. Kubernetes pods and services running (`kubectl get pods` and `kubectl get svc`).
8. Application opened in the browser from Kubernetes, and the new pod after deleting the backend pod.

**D. Declaration:**

> I hereby declare that the submitted implementation has been completed by me and the screenshots represent my actual work.

Upload the PDF to Moodle and attach it to your Pull Request.



## 6. Instructions

1. Work only in your own fork using your own GitHub and Docker Hub accounts.
2. Do not hardcode passwords or tokens in the repository.
3. Do not share your access tokens with anyone.
4. Screenshots must be genuine.
5. Be ready to explain your Dockerfiles, Compose file, volume, network, Kubernetes files and workflow in the viva.

## 7. Final Checklist

- [ ] Repository forked
- [ ] Frontend and backend Dockerfiles created
- [ ] `docker-compose.yml` working with network, volume and health check
- [ ] Images pushed to Docker Hub
- [ ] `docker-compose.deploy.yml` uses Docker Hub images
- [ ] Data persistence verified
- [ ] `k8s/` folder created and applied, all pods `Running`
- [ ] Pull Request created with correct title
- [ ] PDF uploaded to Moodle and attached to the Pull Request

**Good Luck!**
