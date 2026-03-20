# Kubernetes Java App

A simple Java application deployed on Kubernetes using Helm.

## Prerequisites

- Docker
- Kubernetes cluster (e.g., Minikube, Kind)
- Helm
- For local development: JDK 11 and Maven

## Local Development

1. Install JDK 11 and Maven.
2. Compile the application: `mvn compile`
3. Run the application: `mvn exec:java`

## Building and Running with Docker

1. Build the Docker image: `docker build -t java-app .`
2. Run the container: `docker run java-app`

## Deploying to Kubernetes

1. Apply the manifests: `kubectl apply -f k8s/`
2. Or use Helm: `helm install java-app ./helm`

## Accessing the Application

The service is exposed as LoadBalancer. Get the external IP: `kubectl get svc java-app-service`

## CI/CD

This project includes pipelines for automated deployment.

### GitHub Actions

1. Set up secrets in your GitHub repository:
   - `DOCKER_USERNAME`: Your Docker Hub username
   - `DOCKER_PASSWORD`: Your Docker Hub password or access token
   - `KUBE_CONFIG`: Base64-encoded kubeconfig for your Kubernetes cluster

2. Push to the `main` branch to trigger the deployment.

The workflow will:
- Build the Java application
- Build and push the Docker image to Docker Hub
- Deploy to the configured Kubernetes cluster using kubectl

### Azure DevOps

1. Create an Azure DevOps project and import this repository.
2. Set up service connections:
   - Docker Registry: Connect to your container registry (e.g., Azure Container Registry or Docker Hub)
   - Kubernetes: Connect to your AKS cluster or Kubernetes service

3. Update the `azure-pipelines.yml` file with your service connection names.

4. Run the pipeline on pushes to `main`.

The pipeline will:
- Build the Java application with Maven
- Build and push the Docker image
- Deploy to Kubernetes using the manifest files