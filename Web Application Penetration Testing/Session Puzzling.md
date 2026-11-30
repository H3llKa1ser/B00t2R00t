# Session Puzzling

Short guide for session puzzling:

- Session IDs should be at least 16 bytes long

- Session IDs should provide at least 64 bits of entropy

- Test for insecure default values in session variables

- Test for common session variables/session variable re-use across different processes

- Test for premature session population of session variables by canceling/manipulating processes unexpectedly


## Stateful Sessions

Content of the session variables in PHP on the web server are located in:

```
ls -la /var/lib/php/sessions/
```
```
cat /var/lib/php/sessions/sess_hvplcmsh88ja77r3dutanmn68u
```

## Stateless Sessions

Example of a stateless session is a JWT token. 

```
Set-Cookie: auth_token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6Imh0Yi1zdGRudCIsImVtYWlsIjoiaHRiLXN0ZG50QGFjYWRlbXkuaHRiIiwidXNlcmlkIjo1fQ.SDV6L9UfR09hJ1C_hbRB1gWh-sjjqf_hYwOZG223Bkk
```

You can decode with the tool: https://jwt.io/

## Vulnerability explained

If we log out of an account, but the session is not destroyed and instead the user_id is set to 0, it could mean that we might use the session of that user ID if we try to access other parts of the application if that user ID exists.

## Weak Session IDs

Types of weak sessions

### 1) Short Session IDs

If the value of the session ID is short and predictable, we can fuzz it and gain access to accounts.

Say that the session contains only 4 characters. We can create a wordlist and try to guess it.

```
crunch 4 4 "abcdefghijklmnopqrstuvwxyz1234567890" -o wordlist.txt
```
```
ffuf -u http://127.0.0.1/profile.php -b 'sessionID=FUZZ' -w wordlist.txt -fc 302 -t 10
```

When guessed, use Burp to validate our finding.

### 2) Insufficient randomness in Session IDs

To check for randomness of a session, in Burp go to Burp Sequencer.

Right-click the login request in Burp and click on Send to Sequencer. Afterward, switch to the Sequencer Tab. Make sure that Burp automatically detected the session cookie in the Token Location Within Response field and that the Cookie option is selected.

Start the live capture, let Burp send a lot of requests to generate traffic to analyze the entrpy of the session.

### 3) Common Session Variables (Authentication Bypass)

Example, password reset process:

If the same session ID is used both on the login and the password reset functionality, we can use this to bypass auth and login with the target account.

### 4) Premature Session Population (Authenticatoin Bypass)

The web server stores data in the session variables before a process is entirely complete or before the result of the process is known.

Example:

Attempt an invallid login, then drop the redirect, then access the post-login page. In short, when you fail to login as the user, take note of the session ID and gain access to the applciation by using that session ID.

