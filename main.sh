#!/bin/bash

# Function to create a new group
create_group() {
    local group_name=$1
    if getent group "$group_name" > /dev/null 2>&1; then
        echo "Error: Group '$group_name' already exists."
        return 1
    fi
    groupadd "$group_name"
}

# Function to create a new user and add to the group
create_user() {
    local user_name=$1
    local group_name=$2
    if id "$user_name" &>/dev/null; then
        echo "Error: User '$user_name' already exists."
        return 1
    fi
    useradd -m -s /bin/bash -g "$group_name" "$user_name"
}

# Function to set password for the user
set_user_password() {
    local user_name=$1
    echo "Setting password for user $user_name"
    passwd "$user_name"
}

# Function to create the directory and set permissions
setup_user_directory() {
    local user_name=$1
    local group_name=$2
    local dir_path="/$user_name"
    mkdir "$dir_path"
    chown "$user_name":"$group_name" "$dir_path"
    chmod 770 "$dir_path"
    chmod +t "$dir_path"
}

# Main script execution
main() {
    # Read group name
    echo "Enter group name:"
    read group_name

    # Create group
    until create_group "$group_name"; do
        echo "Please enter a different group name:"
        read group_name
    done

    # Read user name
    echo "Enter user name:"
    read user_name

    # Create user
    until create_user "$user_name" "$group_name"; do
        echo "Please enter a different user name:"
        read user_name
    done

    # Set user password
    set_user_password "$user_name"

    # Set up user directory
    setup_user_directory "$user_name" "$group_name"
}

# Ensure script is executed
chmod +x "$0"

# Run the main function
main