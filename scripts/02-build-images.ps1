# Construye las imágenes v1, v2 y v3 (defectuosa) con Docker y las carga en minikube.
$versiones = @(
    @{ tag = 'v1'; color = '#2563eb'; broken = 'false' },  # azul
    @{ tag = 'v2'; color = '#16a34a'; broken = 'false' },  # verde
    @{ tag = 'v3'; color = '#dc2626'; broken = 'true'  }   # roja, sin /healthz
)
foreach ($v in $versiones) {
    docker build -t "taller-app:$($v.tag)" `
        --build-arg "VERSION=$($v.tag)" --build-arg "COLOR=$($v.color)" --build-arg "BROKEN=$($v.broken)" app
    minikube image load "taller-app:$($v.tag)"
}
minikube image ls | Select-String taller-app
