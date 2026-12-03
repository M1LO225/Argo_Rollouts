# Levanta minikube, instala el controlador de Argo Rollouts y el plugin de kubectl.
# Requiere Docker Desktop en ejecución.
$ErrorActionPreference = 'Continue'

minikube start   # reutiliza el clúster existente si ya hay uno

kubectl create namespace argo-rollouts --dry-run=client -o yaml | kubectl apply -f -
kubectl apply --server-side -n argo-rollouts -f https://github.com/argoproj/argo-rollouts/releases/latest/download/install.yaml
kubectl -n argo-rollouts rollout status deployment/argo-rollouts --timeout=180s

# Plugin kubectl-argo-rollouts (Windows)
$bin = Join-Path $HOME 'bin'
New-Item -ItemType Directory -Force $bin | Out-Null
$plugin = Join-Path $bin 'kubectl-argo-rollouts.exe'
if (-not (Test-Path $plugin)) {
    Invoke-WebRequest -Uri 'https://github.com/argoproj/argo-rollouts/releases/latest/download/kubectl-argo-rollouts-windows-amd64' -OutFile $plugin
}
if (($env:Path -split ';') -notcontains $bin) { $env:Path = "$bin;$env:Path" }
kubectl argo rollouts version

kubectl apply -f k8s/namespace.yaml
