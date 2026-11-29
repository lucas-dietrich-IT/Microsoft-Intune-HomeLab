<#
.SYNOPSIS
    Crée des utilisateurs Entra ID à partir d'un fichier CSV (homelab).

.DESCRIPTION
    Lit un CSV (FirstName, LastName, Department), crée chaque compte dans
    Entra ID avec un mot de passe temporaire aléatoire, et oblige
    l'utilisateur à le changer à sa première connexion.

.PREREQUIS
    Install-Module Microsoft.Graph -Scope CurrentUser
    Un compte avec le rôle User Administrator (ou plus).

.EXAMPLE
    .\New-BulkUsers.ps1 -CsvPath .\users.csv -Domain "monlab.onmicrosoft.com"
#>

param(
    [Parameter(Mandatory)][string]$CsvPath,
    [Parameter(Mandatory)][string]$Domain
)

# Génère un mot de passe temporaire de 14 caractères
function New-TempPassword {
    $chars = (48..57) + (65..90) + (97..122)
    return (-join ($chars | Get-Random -Count 12 | ForEach-Object { [char]$_ })) + "!9"
}

Connect-MgGraph -Scopes "User.ReadWrite.All" -NoWelcome

$results = foreach ($row in Import-Csv -Path $CsvPath) {
    $nickname = "$($row.FirstName).$($row.LastName)".ToLower()
    $upn      = "$nickname@$Domain"
    $password = New-TempPassword

    # On saute l'utilisateur s'il existe déjà
    if (Get-MgUser -Filter "userPrincipalName eq '$upn'" -ErrorAction SilentlyContinue) {
        Write-Warning "Existe déjà : $upn"
        continue
    }

    try {
        New-MgUser -DisplayName "$($row.FirstName) $($row.LastName)" `
                   -GivenName $row.FirstName `
                   -Surname $row.LastName `
                   -UserPrincipalName $upn `
                   -MailNickname $nickname `
                   -Department $row.Department `
                   -UsageLocation "CA" `
                   -AccountEnabled `
                   -PasswordProfile @{ Password = $password; ForceChangePasswordNextSignIn = $true } | Out-Null

        Write-Host "Créé : $upn" -ForegroundColor Green
        [pscustomobject]@{ UPN = $upn; TempPassword = $password }
    }
    catch {
        Write-Warning "Échec pour $upn : $($_.Exception.Message)"
    }
}

# Affiche les mots de passe temporaires à transmettre aux utilisateurs
$results | Format-Table -AutoSize

Disconnect-MgGraph | Out-Null
