#--Gratuit, fiable, instantané
#-----------------------------
# ================================
# SURVEILLANCE RESEAU - TELEGRAM
# Auteur : Abdiel Kisumba
# ================================

# ---- CONFIG ----
$EquipementNom = "Routeur Principal"
$EquipementIP  = "192.168.1.1"

$BotToken = "XXXXXXXXX:YYYYYYYYYYYYYYYYYY"
$ChatID   = "123456789"

# ---- TEST PING ----
$Ping = Test-Connection -ComputerName $EquipementIP -Count 2 -Quiet

if ($Ping -eq $false) {

    $Message = @"
*ALERTE RESEAU*

Equipement : $EquipementNom
IP         : $EquipementIP
Date       : $(Get-Date -Format "dd/MM/yyyy HH:mm")

Statut : INJOIGNABLE
"@

    $Uri = "https://api.telegram.org/bot$BotToken/sendMessage"

    Invoke-RestMethod -Uri $Uri -Method Post -ContentType "application/json" -Body (@{
        chat_id = $ChatID
        text = $Message
        parse_mode = "Markdown"
    } | ConvertTo-Json)
}

# Résultat reçu sur Telegram
----------------------------
# ALERTE RESEAU
Equipement : Routeur Principal
IP : 192.168.1.1
Statut : INJOIGNABLE

#---------------------
# onctionne avec Twilio / Africa’s Talking / Orange / Airtel API

# ================================
# SURVEILLANCE RESEAU - SMS
# Auteur : Abdiel Kisumba
# ================================

$EquipementNom = "Switch Core"
$EquipementIP  = "192.168.1.2"

$NumeroSMS = "+243XXXXXXXXX"

# API SMS (exemple)
$ApiUrl = "https://api.smsprovider.com/send"

$ApiKey = "CLE_API_SMS"

$Ping = Test-Connection -ComputerName $EquipementIP -Count 2 -Quiet

if ($Ping -eq $false) {

    $Message = "ALERTE RESEAU: $EquipementNom ($EquipementIP) INJOIGNABLE - $(Get-Date)"

    Invoke-RestMethod -Uri $ApiUrl -Method Post -Body @{
        api_key = $ApiKey
        to      = $NumeroSMS
        message = $Message
        sender  = "SAFINA-NET"
    }
}


