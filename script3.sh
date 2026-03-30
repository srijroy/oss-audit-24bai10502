#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Srijan Roy
# Reg No: 24BAI10502
# Course: Open Source Software

# list of directories to check
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var" "/opt")

# git config file locations
GIT_SYSTEM_CONFIG="/etc/gitconfig"
GIT_USER_CONFIG="$HOME/.gitconfig"

echo "================================"
echo " Disk and Permission Auditor"
echo "================================"
echo ""
echo "Checking system directories..."
echo ""
printf "%-20s %-12s %-8s %-8s %-8s\n" "Directory" "Permissions" "Owner" "Group" "Size"
echo "------------------------------------------------------------"

# for loop going through each directory in the array
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld gives directory info, awk picks out the columns we need
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "%-20s %-12s %-8s %-8s %-8s\n" "$DIR" "$PERMS" "$OWNER" "$GROUP" "${SIZE:-N/A}"
    else
        printf "%-20s %s\n" "$DIR" "does not exist on this system"
    fi
done

echo ""
echo "================================"
echo " Git Config File Check"
echo "================================"
echo ""

# checking git specific config files (our chosen software is git)
if [ -f "$GIT_SYSTEM_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $1, $3, $4}')
    SIZE=$(du -sh "$GIT_SYSTEM_CONFIG" 2>/dev/null | cut -f1)
    echo "System config : $GIT_SYSTEM_CONFIG"
    echo "Permissions   : $PERMS"
    echo "Size          : ${SIZE:-very small}"
else
    echo "System config ($GIT_SYSTEM_CONFIG) not found"
    echo "(This is fine if no system-wide git config has been set)"
fi

echo ""

# check user level git config
if [ -f "$GIT_USER_CONFIG" ]; then
    PERMS=$(ls -l "$GIT_USER_CONFIG" | awk '{print $1, $3, $4}')
    echo "User config   : $GIT_USER_CONFIG"
    echo "Permissions   : $PERMS"
else
    echo "User config ($GIT_USER_CONFIG) not found"
    echo "Run: git config --global user.name 'Your Name' to create it"
fi

echo ""
echo "-- Why permissions matter --"
echo "/etc is readable by everyone - configuration should be transparent"
echo "/home belongs to each user - personal data stays private"
echo "/tmp has sticky bit (1777) - shared space but you can't delete others' files"
echo "================================"
