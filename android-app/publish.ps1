<#
.SYNOPSIS
  Atalhos de publicação no Google Play via Gradle Play Publisher.

.EXAMPLE
  ./publish.ps1 beta            # promove build do alpha p/ teste aberto
  ./publish.ps1 prod           # promove beta p/ producao, rollout 10%
  ./publish.ps1 prod 0.5       # producao, rollout 50%
  ./publish.ps1 prod-full      # producao, 100%
  ./publish.ps1 upload beta    # sobe build NOVO direto (precisa bump versionCode)
#>
param(
  [Parameter(Mandatory)] [string]$Step,
  [string]$Arg
)

$gw = Join-Path $PSScriptRoot 'gradlew.bat'
Set-Location $PSScriptRoot   # gradlew precisa rodar na raiz do projeto Gradle

switch ($Step) {
  'beta' {
    & $gw promoteReleaseArtifact --from-track alpha --promote-track beta
  }
  'prod' {
    $frac = if ($Arg) { $Arg } else { '0.10' }
    & $gw promoteReleaseArtifact --from-track beta --promote-track production `
        --release-status inProgress --user-fraction $frac
  }
  'prod-full' {
    & $gw promoteReleaseArtifact --promote-track production --release-status completed
  }
  'upload' {
    if (-not $Arg) { throw "uso: ./publish.ps1 upload <track>  (internal|alpha|beta|production)" }
    & $gw publishReleaseBundle --track $Arg
  }
  default {
    throw "passo desconhecido: '$Step'. use: beta | prod [fracao] | prod-full | upload <track>"
  }
}
