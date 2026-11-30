# État des lieux des outils du vibe coding (Windows).
# Ne modifie rien. Une ligne par élément : outil|statut|détail
# statut : ok, manquant ou a_faire

# Relit le PATH du système : un outil installé depuis l'ouverture de Claude
# est ainsi trouvé sans redémarrer.
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
            [Environment]::GetEnvironmentVariable('Path', 'User')

function Trouver($nom, $chemins) {
    $c = Get-Command $nom -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($c) { return $c.Source }
    foreach ($p in $chemins) { if ($p -and (Test-Path $p)) { return $p } }
    return $null
}

$arch = $env:PROCESSOR_ARCHITECTURE
Write-Output "systeme|ok|Windows $([Environment]::OSVersion.Version) $arch"

$winget = Trouver 'winget' @()
if ($winget) { Write-Output "winget|ok|" } else { Write-Output "winget|manquant|" }

# --- Git ---
$git = Trouver 'git' @("$env:ProgramFiles\Git\cmd\git.exe", "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe")
if ($git) {
    $v = (& $git --version 2>$null) -replace 'git version ', ''
    Write-Output "git|ok|$v"
} else { Write-Output "git|manquant|" }

# --- Node.js et npm ---
$node = Trouver 'node' @("$env:ProgramFiles\nodejs\node.exe")
if ($node) {
    $v = (& $node --version 2>$null) -replace '^v', ''
    $maj = 0; [int]::TryParse(($v -split '\.')[0], [ref]$maj) | Out-Null
    if ($maj -ge 20) { Write-Output "node|ok|$v" }
    else { Write-Output "node|a_faire|version $v trop ancienne (20 minimum)" }
} else { Write-Output "node|manquant|" }
$npm = Trouver 'npm.cmd' @("$env:ProgramFiles\nodejs\npm.cmd")
if ($npm) { Write-Output "npm|ok|$(& $npm --version 2>$null)" } else { Write-Output "npm|manquant|" }

# --- CLI GitHub et connexion ---
$gh = Trouver 'gh' @("$env:ProgramFiles\GitHub CLI\gh.exe", "$env:LOCALAPPDATA\Programs\GitHub CLI\gh.exe")
if ($gh) {
    $v = ((& $gh --version 2>$null) | Select-Object -First 1) -split ' ' | Select-Object -Index 2
    Write-Output "gh|ok|$v"
    & $gh auth status --hostname github.com *> $null
    if ($LASTEXITCODE -eq 0) {
        $login = & $gh api user --jq .login 2>$null
        Write-Output "gh_connexion|ok|$login"
    } else { Write-Output "gh_connexion|a_faire|pas encore connecté à GitHub" }
} else {
    Write-Output "gh|manquant|"
    Write-Output "gh_connexion|a_faire|installer gh d'abord"
}

# --- VS Code ---
$code = Trouver 'code' @("$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe", "$env:ProgramFiles\Microsoft VS Code\Code.exe")
if ($code) { Write-Output "vscode|ok|$code" } else { Write-Output "vscode|manquant|" }

# --- Identité Git ---
if ($git) {
    $nom = & $git config --global user.name 2>$null
    $mail = & $git config --global user.email 2>$null
    if ($nom -and $mail) { Write-Output "git_identite|ok|$nom" }
    else { Write-Output "git_identite|a_faire|nom ou e-mail non réglé" }
} else { Write-Output "git_identite|a_faire|installer Git d'abord" }
