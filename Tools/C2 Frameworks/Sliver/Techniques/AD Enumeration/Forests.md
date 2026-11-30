# Forests

### 1) System.DirectoryServices namespace

```
sliver (BEACON) > execute -p powershell $Forest = [System.DirectoryServices.ActiveDirectory.Forest]::GetCurrentForest(); $Forest.Domains
```


