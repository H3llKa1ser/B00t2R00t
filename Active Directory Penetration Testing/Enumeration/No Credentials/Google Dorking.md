# Google Dorking

### 1) Filetype enumeration

Search for potentially important files that might expose information about a target like tech stack, email addresses, etc

```
filetype:pdf inurl:domain.local
```

### 2) Email address enumeration

```
intext:"@domain.local" inurl:domain.local
```
