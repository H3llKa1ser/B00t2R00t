# IP Addresses

## Private Ranges

### 1) 192.168.x.x

```
for a in {1..255};do
    for b in {1..255};do
        echo "192.168.$a.$b" >> ips.txt
    done
done
```

### 2) 172.x.x.x

```
for a in {16..31}; do
  for b in {0..255}; do
    for c in {0..255}; do
      echo "172.$a.$b.$c" >> ips.txt
    done
  done
done
```

### 3) 10.x.x.x

```
for a in {0..255}; do
  for b in {0..255}; do
    for c in {0..255}; do
      echo "10.$a.$b.$c" >> ips.txt
    done
  done
done
```

