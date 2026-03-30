#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Srijan Roy
# Reg No: 24BAI10502
# Course: Open Source Software

# package i am checking - git is my chosen software
PACKAGE="git"

echo "================================"
echo " FOSS Package Inspector"
echo "================================"
echo ""
echo "Checking package: $PACKAGE"
echo ""

# check if package is installed - handles both rpm and debian systems
if command -v rpm &>/dev/null && rpm -q "$PACKAGE" &>/dev/null; then
    # rpm based (like fedora or centos)
    echo "STATUS: $PACKAGE is installed (RPM system)"
    echo ""
    rpm -qi "$PACKAGE" | grep -E "Version|License|Summary"

elif command -v dpkg &>/dev/null && dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
    # debian based (like ubuntu)
    echo "STATUS: $PACKAGE is installed (Debian system)"
    echo ""
    dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "Package:", $2, "\nVersion:", $3}'
    dpkg-query -W -f='Summary: ${Description}\n' "$PACKAGE" 2>/dev/null

elif command -v git &>/dev/null; then
    # git found directly even if not in package manager
    GIT_VERSION=$(git --version)
    echo "STATUS: $PACKAGE is installed"
    echo ""
    echo "Version : $GIT_VERSION"
    echo "License : GPL v2"
    echo "Summary : Distributed version control system"

else
    echo "STATUS: $PACKAGE is NOT installed"
    echo ""
    echo "To install it:"
    echo "  Ubuntu/Debian : sudo apt install $PACKAGE"
    echo "  Fedora/CentOS : sudo dnf install $PACKAGE"
fi

echo ""
echo "================================"
echo " Philosophy Note"
echo "================================"
echo ""

# case statement to print a note about each package
case $PACKAGE in
    git)
        echo "Git was made by Linus Torvalds after BitKeeper (a proprietary tool)"
        echo "revoked its free license. He built Git in about 2 weeks."
        echo "Now it is the most used version control system in the world."
        ;;
    httpd | apache2)
        echo "Apache HTTP Server powers around 30 percent of all websites."
        echo "It showed that community-built software could beat paid products."
        ;;
    mysql | mariadb)
        echo "MySQL uses a dual license - GPL for open use, commercial for businesses."
        echo "MariaDB was forked when Oracle bought MySQL - a lesson in community vs corporate."
        ;;
    vlc)
        echo "VLC was built by students in Paris who needed to stream video on campus."
        echo "No company funded it. Just students solving a real problem."
        ;;
    firefox)
        echo "Firefox is run by Mozilla, a nonprofit. Its goal is keeping the web open."
        echo "It exists to give users a choice, not to make profit."
        ;;
    python3 | python)
        echo "Python is built entirely by the community through PEPs (Python Enhancement Proposals)."
        echo "Anyone can propose a change. That is real open governance."
        ;;
    libreoffice)
        echo "LibreOffice was forked from OpenOffice when Oracle took over Sun."
        echo "The community did not like where it was heading, so they forked it."
        ;;
    *)
        echo "$PACKAGE is part of the open source world."
        echo "Someone built it, shared it, and now others rely on it."
        ;;
esac

echo ""
echo "================================"
