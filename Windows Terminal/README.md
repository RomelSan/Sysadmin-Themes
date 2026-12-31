# Windows Terminal Profiles

You can open the settings file directly using keyboard shortcuts.  
Open settings file: `ctrl+shift+,`  
Also you can take a look at the auto generated file: `ctrl+alt+,`

## Creating profile

1. Click Settings.

![Demo 01](./screenshot.png?raw=true)  

Click "Open JSON file"

Or Shift + Click Settings

The settings are in Json format.

2. Create a named `cmd` profile with a custom font and theme:

```json
{
    "guid": "{0caa0dad-35be-5f56-a8ff-afceeeaa6101}",
    "name": "cmd",
    "commandline": "cmd.exe",
    "tabTitle": "Command Prompt",
    "colorScheme" : "One Half Dark",
    "fontFace": "Cascadia Code PL",
    "fontSize" : 11,
    "historySize" : 9001,
    "hidden": false
},
```

You can generate a unique GUID using PowerShell by running: `New-Guid`

In your code editor it should look like:  
![Demo 02](./screenshot-code.png?raw=true)

Note: The last profile at the bottom should not have a trailing `,` comma.

3. For examples, check: 

   [Windows Terminal settings example simple.json](./Settings%20Example/Windows%20Terminal%20settings%20example%20simple.json)   

   [Windows Terminal settings example advanced.json](./Settings%20Example/Windows%20Terminal%20settings%20example%20advanced.json)  

   and the [Themes](./Themes/) folder.


