# Requirements: terminal-icons, Starship
# Install-Module -Name Terminal-Icons -Repository PSGallery

#opt-out of telemetry before doing anything, only if PowerShell is run as admin
if ([bool]([System.Security.Principal.WindowsIdentity]::GetCurrent()).IsSystem) {
    [System.Environment]::SetEnvironmentVariable('POWERSHELL_TELEMETRY_OPTOUT', 'true', [System.EnvironmentVariableTarget]::Machine)
}

# StarShip
$ENV:STARSHIP_CONFIG = "$HOME\.starship\starship.toml"
# $ENV:STARSHIP_DISTRO = "󰖳 $env:USERNAME "
$ENV:STARSHIP_DISTRO = " Tatsuya "
Invoke-Expression (&starship init powershell)
# $ENV:STARSHIP_DISTRO = "󰖳 $env:USERNAME "
# Icons for starship distro: 󰖳    󰊠    󰇥  󰆚  󰆧  󰆥  󰞷         
# Font Name: 'CaskaydiaCove Nerd Font'

# Oh My Posh
# oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH/tokyonight_storm.omp.json" | Invoke-Expression
# oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\powerlevel10k_modern.omp.json" | Invoke-Expression

# PSReadLine
Import-Module PSReadLine
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows

# Terminal Icons Module
Import-Module terminal-icons

# FastFetch
$fastfetch = "D:\Tools\FastFetch\fastfetch.exe"
if (Test-Path $fastfetch) {
   # D:\Tools\FastFetch\fastfetch.exe --config D:\Tools\fastfetch\themes\tatsuya.jsonc
	D:\Tools\fastfetch\fastfetch.exe --config D:\Tools\fastfetch\themes\umbrella.jsonc
} else {
    # Write-Host "The file does not exist."
}
