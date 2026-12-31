# Show Icons in Powershell

Install Icons module

```powershell
Install-Module -Name Terminal-Icons -Repository PSGallery
```

Test it by loading

```powershell
Import-Module -Name Terminal-Icons
```

## Add this to the Powershell Profile

Open PowerShell profile configuration file: `Microsoft.PowerShell_profile.ps1`

```powershell
code $PROFILE
```

If you don't have Visual Studio Code, then instead of `code` use `notepad++ $PROFILE`

Then add this code to the profile to load the icons module on each PowerShell session:

```powershell
Import-Module -Name Terminal-Icons
```



## Credits

* [My Ultimate PowerShell Prompt with Oh My Posh and the Windows Terminal (Scott Hanselman)](https://www.hanselman.com/blog/my-ultimate-powershell-prompt-with-oh-my-posh-and-the-windows-terminal)
* [Terminal-Icons on GitHub](https://github.com/devblackops/Terminal-Icons)
* [Terminal-Icons on PowerShell Gallery](https://www.powershellgallery.com/packages/Terminal-Icons/)

