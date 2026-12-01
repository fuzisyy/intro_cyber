#!/bin/bash

# Define the three usernames
USERS=("user1" "user2" "user3")

echo "Starting environment setup..."

# Loop through each user to check home directories, create users, and set up folders
for user in "${USERS[@]}"; do
    HOME_DIR="/home/$user"

    # If the home directory already exists, delete everything inside it
    if [ -d "$HOME_DIR" ]; then
        echo "Home directory $HOME_DIR already exists. Deleting all existing contents..."
        rm -rf "$HOME_DIR"/* "$HOME_DIR"/.[!.]* "$HOME_DIR"/..?* 2>/dev/null
    fi

    # Create the user with a home directory if they do not already exist
    if ! id "$user" &>/dev/null; then
        echo "Creating user $user with home directory $HOME_DIR..."
        useradd -m "$user"
    else
        echo "User $user already exists. Ensuring home directory exists..."
        mkdir -p "$HOME_DIR"
    fi

    # Create "homework" and "projects" directories inside the user's home directory
    echo "Creating 'homework' and 'projects' directories for $user..."
    mkdir -p "$HOME_DIR/homework" "$HOME_DIR/projects"

    # Set proper ownership of the home directory and subdirectories
    chown -R "$user:$user" "$HOME_DIR"
done

# Create "homework1" in User 1's homework directory with the text "My Answers"
echo "Creating 'homework1' in user1's homework directory..."
echo "My Answers" > /home/user1/homework/homework1
chown user1:user1 /home/user1/homework/homework1

# Create a hard link in User 2's homework directory pointing to User 1's homework1
echo "Creating a hard link to 'homework1' in user2's homework directory..."
ln /home/user1/homework/homework1 /home/user2/homework/homework1

# Create a symbolic (soft) link in User 3's homework directory pointing to User 1's homework1
echo "Creating a symbolic link to 'homework1' in user3's homework directory..."
ln -s /home/user1/homework/homework1 /home/user3/homework/homework1

# Print the contents of "homework1" for each user
echo "----------------------------------------"
echo "Printing contents of 'homework1' for each user:"
for user in "${USERS[@]}"; do
    echo "Contents for $user:"
    cat "/home/$user/homework/homework1"
done
echo "----------------------------------------"

echo "Setup complete!"
