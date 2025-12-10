# Linux User Management Script

A bash script for automating user and group management tasks on Linux systems. This project was created as preparation for the **LPI Linux Essentials Certification**.

## Overview

This script streamlines the process of creating users and groups, eliminating the need for repetitive manual commands and reducing the risk of syntax errors. It handles all aspects of user provisioning including group creation, user creation, password setup, directory creation, and permission configuration.

## Features

- **Group Creation**: Creates new groups with duplicate name validation
- **User Creation**: Creates new users with duplicate name validation and assigns them to a specified group
- **Password Management**: Prompts for password setup for new users
- **Directory Setup**: Creates a dedicated directory at the root filesystem for each user
- **Permission Configuration**: Sets appropriate ownership and permissions (770 with sticky bit)

## Requirements

- Linux operating system
- Root/sudo privileges (required for user and group management)
- Bash shell

## Usage

1. Make the script executable (if not already):
   ```bash
   chmod +x main.sh
   ```

2. Run the script with root privileges:
   ```bash
   sudo ./main.sh
   ```

3. Follow the interactive prompts:
   - Enter a group name (must be unique)
   - Enter a username (must be unique)
   - Set the password for the new user

## What the Script Does

1. **Creates a group** - Validates that the group name doesn't already exist
2. **Creates a user** - Validates uniqueness, sets bash as the login shell, and assigns the user to the created group
3. **Sets password** - Prompts for user password configuration
4. **Creates directory** - Creates `/<username>` at the root of the filesystem
5. **Sets ownership** - Assigns the directory to the new user and group
6. **Sets permissions** - Applies 770 permissions (owner and group have full control)
7. **Applies sticky bit** - Ensures only the file owner can delete files in the directory

## Permissions Explained

| Permission | Value | Description |
|------------|-------|-------------|
| Owner | rwx (7) | Full control |
| Group | rwx (7) | Full control |
| Others | --- (0) | No access |
| Sticky bit | +t | Only file owners can delete their files |

## Related LPI Linux Essentials Topics

This script covers concepts from the following certification modules:
- Module 11 - Basic Scripting
- Module 16 - Creating Users and Groups
- Module 17 - Ownership and Permissions

## Commands Used

- `groupadd` - Create new groups
- `useradd` - Create new users
- `passwd` - Set user passwords
- `mkdir` - Create directories
- `chown` - Change file ownership
- `chmod` - Change file permissions
- `getent` - Query system databases
- `id` - Display user identity

## License

This project is for educational purposes as part of LPI Linux Essentials certification preparation.
