# Go API com Kubernetes (Minikube)

API simples escrita em Go e implantada localmente usando Kubernetes via Minikube 🚀

## 📦 Pré-requisitos

- [Go 1.24.5](https://go.dev/dl/)
- [Docker](https://www.docker.com/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Minikube](https://minikube.sigs.k8s.io/)

## 🚀 Como rodar localmente

### 1. Inicie o Minikube com suporte a Docker local

```bash
minikube start --driver=docker
eval $(minikube docker-env)
```

### 2. Rode o script de deploy

```bash
chmod +x deploy.sh
./deploy.sh
```

Isso vai:

- Buildar a imagem local do Go

- Aplicar os manifests Kubernetes

- Abrir a API no navegador

### 3. Acessar a API

A API será aberta automaticamente. Também pode acessar manualmente:

```bash
minikube service hello-api-service
```

### 4. Testar

curl http://<ip-local>:<porta>/hello

### 5. Estrutura

```bash
.
├── main.go
├── go.mod
├── Dockerfile
├── deploy.sh
├── README.md
└── k8s/
    ├── deployment.yaml
    └── service.yaml
```

## Para resetar

```bash
kubectl delete -f k8s/
minikube delete
```
