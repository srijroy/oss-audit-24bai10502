#!/bin/bash
# Script 4: Log File Analyzer
# Author: Srijan Roy
# Reg No: 24BAI10502
# Course: Open Source Software
# Usage: ./script4_log_analyzer.sh /path/to/logfile [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error

# first argument is the log file, second is keyword (default is "error")
LOGFILE=$1
KEYWORD=${2:-"error"}

COUNT=0
MATCH_LINES=()

echo "================================"
echo " Log File Analyzer"
echo "================================"
echo ""

# check if user gave a file argument at all
if [ -z "$LOGFILE" ]; then
    echo "ERROR: no log file given."
    echo "Usage: $0 /path/to/logfile [keyword]"
    echo ""
    echo "Try: /var/log/syslog or /var/log/messages"
    exit 1
fi

# check if file exists - if not try some fallback locations
if [ ! -f "$LOGFILE" ]; then
    echo "File '$LOGFILE' not found. Trying fallback locations..."
    echo ""

    ATTEMPT=0
    RETRY=true

    # do-while style retry loop (bash doesn't have do-while so we simulate it)
    while $RETRY; do
        ATTEMPT=$((ATTEMPT + 1))

        case $ATTEMPT in
            1) FALLBACK="/var/log/syslog" ;;
            2) FALLBACK="/var/log/messages" ;;
            3) FALLBACK="/var/log/kern.log" ;;
        esac

        if [ -f "$FALLBACK" ]; then
            echo "Found: $FALLBACK - using this instead"
            LOGFILE="$FALLBACK"
            RETRY=false
        elif [ $ATTEMPT -ge 3 ]; then
            echo "Could not find any log file to use. Please give a valid path."
            exit 1
        fi
    done
fi

# check if file is empty
if [ ! -s "$LOGFILE" ]; then
    echo "WARNING: file is empty, nothing to analyze."
    exit 0
fi

echo "Log file : $LOGFILE"
echo "Keyword  : $KEYWORD"
echo ""
echo "Scanning..."
echo ""

# while read loop - reads the file line by line
# IFS= makes sure spaces at the start/end are kept
# -r stops backslash from being treated as escape
while IFS= read -r LINE; do
    # if the line contains the keyword (case insensitive) count it
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
        MATCH_LINES+=("$LINE")
    fi
done < "$LOGFILE"

echo "--------------------------------"
echo "Result: '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# show last 5 matching lines if any were found
if [ $COUNT -gt 0 ]; then
    echo "Last 5 matching lines:"
    echo "--------------------------------"

    TOTAL=${#MATCH_LINES[@]}
    START=$(( TOTAL > 5 ? TOTAL - 5 : 0 ))

    for (( i=START; i<TOTAL; i++ )); do
        # cut line at 100 chars so it doesnt overflow
        echo "  [$(( i - START + 1 ))] ${MATCH_LINES[$i]:0:100}"
    done
else
    echo "No matches found. Try a different keyword."
    echo "Example: $0 $LOGFILE WARNING"
fi

echo ""
echo "================================"
