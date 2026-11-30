# Generate Usernames

Tool: https://github.com/urbanadventurer/username-anarchy

### 1) Generate a wordlist with multiple permutations of a username, given from first and last name

```
username-anarchy John Smith
```

### 2) Display all available formats username-anarchy uses

```
username-anarchy --list-formats
```

### 3) Generate usernames based on naming conventions specific to a country

```
username-anarchy --country greece --auto
```

### 4) Identify the format of an existing username

```
username-anarchy --recognise j.smith
```

### 5) Generate a username list by selecting a specific format

```
username-anarchy --input-file usernames.txt --select-format first.last
```

### 6) Save the generated list to a file, then append an appropriate domain prefix to check for AD usernames

```
#!/bin/bash

input_file="usernames.txt"
output_file="formatted_usernames.txt"
domain="DOMAIN"

while IFS= read -r line; do
  echo "${domain}\\${line}" >> "$output_file"
done < "$input_file"
```

## Alternate Tool: linkedin2username

Tool: https://github.com/initstring/linkedin2username

Usage

### 1) Scrape a target company's linkedin page

```
uv run python linkedin2username.py -c targetcompany.com
```
