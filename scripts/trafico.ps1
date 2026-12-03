# Envía N peticiones al servicio desde dentro del clúster y cuenta qué versión respondió.
# Uso:  .\scripts\trafico.ps1                       (canary, 50 peticiones)
#       .\scripts\trafico.ps1 -Servicio app-bluegreen-active
#       .\scripts\trafico.ps1 -Servicio app-bluegreen-preview
param(
    [string]$Servicio = 'app-canary',
    [int]$Peticiones = 50
)
$cmd = "for i in `$(seq 1 $Peticiones); do curl -s http://$Servicio/version; done | sort | uniq -c"
kubectl run "curl-$(Get-Random)" -n taller-rollouts --rm -i --restart=Never --quiet `
    --image=curlimages/curl:8.10.1 --command -- sh -c $cmd
