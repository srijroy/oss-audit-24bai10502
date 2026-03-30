#!/bin/bash
# Script 1: System Identity Report
# Author: Srijan Roy
# Reg No: 24BAI10502
# Course: Open Source Software

# my name and the software i picked for this audit
STUDENT_NAME="Srijan Roy"
REG_NO="24BAI10502"
SOFTWARE_CHOICE="Git"

# getting system info using command substitution
KERNEL=$(uname -r)
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%d %B %Y')
CURRENT_TIME=$(date '+%H:%M:%S')

# linux kernel uses GPL v2
OS_LICENSE="GPL v2 (GNU General Public License version 2)"

echo "================================"
echo " Open Source Audit - $STUDENT_NAME"
echo " Reg No: $REG_NO"
echo "================================"
echo ""
echo "Software chosen: $SOFTWARE_CHOICE"
echo ""
echo "-- System Info --"
echo "Distro  : $DISTRO"
echo "Kernel  : $KERNEL"
echo "User    : $USER_NAME"
echo "Home    : $HOME_DIR"
echo "Uptime  : $UPTIME"
echo "Date    : $CURRENT_DATE"
echo "Time    : $CURRENT_TIME"
echo ""
echo "-- License Info --"
echo "This OS is covered under: $OS_LICENSE"
echo "GPL v2 means the source code must stay open and free."
echo "Any changes you make and distribute must also be open source."
echo "================================"
