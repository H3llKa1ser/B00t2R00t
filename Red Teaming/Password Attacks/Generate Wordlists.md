# Generate Wordlists

Tools: cupp, crunch, cewl

Repo: https://github.com/Mebus/cupp

### 1) Use CUPP in an interactive mode to generate wordlist based on information provided

```
cupp -i
```

### 2) Generate wordlist from a website

```
cewl -d DEPTH -m MIN_WORD_LENGTH -w OUTPUT_FILE https://domain.local
```

### 3) Generate wordlists based on parameters

```
crunch MIN_LENGTH MAX_LENGTH CHARSET -t PATTERN -o OUTPUT_FILE
```

Where:

- <min_length> and <max_length>: Defines the minimum and maximum length of the generated passwords.
- <charset>: Defines which characters to include (e.g., lowercase, uppercase, digits, symbols).
- -t <pattern>: Dpecifies a pattern to follow when generating passwords.
- -o <output_file>: Saves the output to a specified file.

Example:

**Generate an 8-character password list that starts with Ab and is followed by 6 digits**

```
crunch 8 8 0123456789 -t Ab%%%%%% -o number_passwords.txt
```
