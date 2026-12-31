# PSReadLine

```powershell
# Edit PowerShell User Profile
notepad++ $PROFILE
# or
code $PROFILE
```

**Edit in Profile**

```powershell
Import-Module PSReadLine

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows
```

| Option              | Description                                                  |
| ------------------- | ------------------------------------------------------------ |
| PredictionSource    | The source of the prediction data.  In this case, it is the history. |
| PredictionViewStyle | The style of the prediction view.  In this case, it is a list view. |
| EditMode            | The edit mode.  In this case, it is Windows.                 |

With these options, you can use the up and down arrow keys to cycle through your command history.

Check out the [Set-PSReadLineOption](https://learn.microsoft.com/en-us/powershell/module/psreadline/set-psreadlineoption?view=powershell-7.4&WT.mc_id=AZ-MVP-4024623#parameters) documentation for more options.



## Get PowerShell History
gc (get-psreadlineoption).historysavepath

### Windows Terminal Search
Ctrl+shift+F

