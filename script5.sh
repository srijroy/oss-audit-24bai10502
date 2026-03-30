#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Srijan Roy
# Reg No: 24BAI10502
# Course: Open Source Software

# alias concept - instead of using alias command directly in script
# (aliases don't work well inside scripts), i'm using a function
# which does the same thing - gives a short name to a repeated action
print_line() {
    echo "================================"
}

echo ""
print_line
echo " Open Source Manifesto Generator"
print_line
echo ""
echo "Answer 3 questions and I will write your manifesto."
echo ""

# read takes input from the user interactively
read -p "1. One open-source tool you use every day: " TOOL
echo ""
read -p "2. In one word, what does freedom mean to you: " FREEDOM
echo ""
read -p "3. One thing you would build and share freely: " BUILD
echo ""

# make sure all three answers were actually filled in
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "Please answer all 3 questions and run again."
    exit 1
fi

# date and output file
DATE=$(date '+%d %B %Y')
USERNAME=$(whoami)
OUTPUT="manifesto_${USERNAME}.txt"

# write the manifesto to the file using > (overwrite) and >> (append)
echo "OPEN SOURCE MANIFESTO" > "$OUTPUT"
echo "Written by: $USERNAME on $DATE" >> "$OUTPUT"
print_line >> "$OUTPUT"
echo "" >> "$OUTPUT"

# building the paragraph using string concatenation with the user's inputs
echo "Every day I use $TOOL, a tool that someone built and decided to" >> "$OUTPUT"
echo "share for free. I never met them, but I benefit from that decision." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "To me freedom means $FREEDOM. That is why open source is important." >> "$OUTPUT"
echo "It is not just about free software - it is about trusting that" >> "$OUTPUT"
echo "sharing knowledge makes things better for everyone." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Someday I want to build $BUILD and release it as open source." >> "$OUTPUT"
echo "The people who built $TOOL did not keep it to themselves." >> "$OUTPUT"
echo "I want to do the same." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "                        - $USERNAME, $DATE" >> "$OUTPUT"
print_line >> "$OUTPUT"

echo ""
print_line
echo "Saved to: $OUTPUT"
print_line
echo ""

# cat shows what was written to the file
cat "$OUTPUT"

echo ""
print_line
