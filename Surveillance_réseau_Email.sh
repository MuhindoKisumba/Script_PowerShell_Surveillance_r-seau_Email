
# SURVEILLANCE MATERIEL RESEAU
# Auteur : Muhindo Kisumba
# ================================

# -------- CONFIGURATION --------
$EquipementNom = "Routeur Principal"
$EquipementIP  = "192.168.1.1"

$SMTPServer = "smtp.gmail.com"
$SMTPPort   = 587
$EmailFrom  = "monitoring@kisumba.com"
$EmailTo    = "admin@kisumba.com"
$EmailUser  = "monitoring@kisumba.com"
$EmailPass  = "MOT_DE_PASSE_EMAIL"   # Utiliser un mot de passe d’application

# -------- TEST DE CONNEXION --------
$Ping = Test-Connection -ComputerName $EquipementIP -Count 2 -Quiet

if ($Ping -eq $false) {

    # -------- MESSAGE EMAIL --------
    $Subject = "ALERTE RESEAU : $EquipementNom INJOIGNABLE"
    $Body = @"
ALERTE RESEAU DETECTEE !

Equipement : $EquipementNom
Adresse IP : $EquipementIP
Date       : $(Get-Date)

Statut : INJOIGNABLE (Ping échoué)

Veuillez vérifier le matériel immédiatement.
"@

    # -------- ENVOI EMAIL --------
    $SecurePass = ConvertTo-SecureString $EmailPass -AsPlainText -Force
    $Credential = New-Object System.Management.Automation.PSCredential ($EmailUser, $SecurePass)

    Send-MailMessage `
        -From $EmailFrom `
        -To $EmailTo `
        -Subject $Subject `
        -Body $Body `
        -SmtpServer $SMTPServer `
        -Port $SMTPPort `
        -UseSsl `
        -Credential $Credential
}

