# PowerShell Profile

You must select between Starship or Oh My Posh. (Can install both but use one at a time)

Starship is easier to handle.

But Oh My Posh is very good too.

## Setup

### Starship

Download and Install Starship

https://github.com/starship/starship  

OR with winget

```
winget install --id Starship.Starship
```

Copy the file **starship.toml** to

```
%USERPROFILE%\.starship\starship.toml
```

### Terminal Icons Module

```powershell
# Terminal Icons (From Internet)
Install-Module Terminal-Icons -Scope CurrentUser

# Or via File (download `Terminal-Icons.7z` from the official repo)
$env:PSModulePath
$ENV:PSModulePath.Split(";")
```

Extract the "Terminal-Icons.7z" contents to:

```powershell
C:\Users\UserName\Documents\PowerShell\Modules
```

## Configure Profile

Open Profile with Editor

```powershell
# Visual Studio Code
code $PROFILE
# Notepad++
start notepad++ $PROFILE
```

When the above command gives an error, make sure to create the profile first.

```powershell
New-Item -Path $PROFILE -Type File -Force
```

Paste the Following

```powershell
# Terminal Icons
Import-Module Terminal-Icons

# Starship Configuration
$ENV:STARSHIP_CONFIG = "$HOME\.starship\starship.toml"
$ENV:STARSHIP_DISTRO = "󰖳 $env:USERNAME "
Invoke-Expression (&starship init powershell)

# Oh My Posh Theme
## oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH/powerlevel10k_rainbow.omp.json" | Invoke-Expression
```

## Updating Modules

```powershell
# Terminal Icons
Update-Module Terminal-Icons
```

---

## Oh My Posh

Install the executable "install-amd64.exe" download from: https://github.com/JanDeDobbeleer/oh-my-posh/releases

```powershell
# Install with winget
winget install --id JanDeDobbeleer.OhMyPosh --exact

# Install from Internet
Set-ExecutionPolicy Bypass -Scope Process -Force; Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://ohmyposh.dev/install.ps1'))
```

### Add to Profile

```powershell
# Oh My Posh Theme
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH/powerlevel10k_rainbow.omp.json" | Invoke-Expression
```

Reload the profile:

```powershell
. $PROFILE
```

### Oh My Posh Themes

```powershell
# Themes Reference
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\jandedobbeleer.omp.json"

# Get Shell Reference
oh-my-posh get shell

# List Themes
Get-PoshThemes -list

# List with Preview
Get-PoshThemes
```

Themes with `minimal` in their names do not require a Nerd Font.

Oh My Posh Themes to Try:

```
Clean-Detailed				$env:POSH_THEMES_PATH\clean-detailed.omp.json
Night-Owl					$env:POSH_THEMES_PATH\night-owl.omp.json
Nordtron					$env:POSH_THEMES_PATH\nordtron.omp.json
tokyo						$env:POSH_THEMES_PATH\tokyo.omp.json
Agnoster					$env:POSH_THEMES_PATH\agnoster.omp.json
Paradox						$env:POSH_THEMES_PATH\paradox.omp.json
powerlevel10k_rainbow		$env:POSH_THEMES_PATH\powerlevel10k_rainbow.omp.json
Robbyrussel					$env:POSH_THEMES_PATH\robbyrussell.omp.json
Pararussel					$env:POSH_THEMES_PATH\pararussel.omp.json
```

## FastFetch

FastFetch:

https://github.com/fastfetch-cli/fastfetch

```powershell
# FastFetch (example path & config; see FastFetch Themes/ for configs)
D:\Tools\FastFetch\fastfetch.exe --load-config D:\Tools\FastFetch\tatsuya.jsonc
```
