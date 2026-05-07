# MuchTodo Containerization & Kubernetes Deployment

## Overview

This project containerizes and deploys the MuchTodo Golang backend application with MongoDB using Docker, Docker Compose, and Kubernetes (Kind).

---

## Architecture

- Backend: Golang REST API (port 8080)
- Database: MongoDB
- Containerization: Docker (multi-stage build)
- Local Orchestration: Docker Compose
- Kubernetes: Kind cluster
# MuchTodo Containerization & Kubernetes Deployment

## Overview

This project containerizes and deploys the MuchTodo Golang backend application with MongoDB using Docker, Docker Compose, and Kubernetes (Kind).

---

## Architecture

- Backend: Golang REST API (port 8080)
- Database: MongoDB
- Containerization: Docker (multi-stage build)
- Local Orchestration: Docker Compose
- Kubernetes: Kind cluster

---

## Prerequisites

- Docker installed
- Docker Compose installed
- Kind installed
- kubectl installed
- WSL recommended for Kubernetes deployment

---

## Docker Setup

### Build Image
```bash
docker build -t muchtodo-backend .

