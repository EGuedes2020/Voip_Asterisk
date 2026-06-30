# VoIP User Management Automation (Asterisk)

Bash script developed to automate the creation of VoIP users in an Asterisk environment.

The script automatically generates the required configurations for new users in the main Asterisk configuration files:

* `sip.conf` — creates SIP user accounts;
* `extensions.conf` — creates call extensions and dial plan entries;
* `voicemail.conf` — creates voicemail accounts.

## Features

* Automated creation of multiple VoIP users;
* User existence verification to prevent duplicated configurations;
* Automatic backup of Asterisk configuration files before changes;
* Generation of SIP, extension, and voicemail configurations;
* Argument validation.

## Requirements

* Linux environment;
* Asterisk installed and configured;
* Access permissions to modify Asterisk configuration files.

## Usage

```bash
sh add_num_users.sh <starting_number> <number_of_users> <password>
```

Example:

```bash
sh add_num_users.sh 8000 5 senha123
```

Creates the users:

```
8000
8001
8002
8003
8004
```

with the password:

```
senha123
```

## Files Modified

The script updates:

```
/etc/asterisk/sip.conf
/etc/asterisk/extensions.conf
/etc/asterisk/voicemail.conf
```

Before modifying these files, a backup is created to prevent configuration loss.

## Purpose

This project was developed to practice Bash scripting, Linux automation, file manipulation, and Asterisk VoIP configuration management, reducing the manual work required to create multiple VoIP users.
