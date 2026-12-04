#!/usr/bin/env bash
# ============================================================
#  sysinfo.sh — System Information Report
#  Author : Aditya Devgan
#  Roll No: 2601060021
#  Course : CSE103 (CO2)
#  Usage  : ./sysinfo.sh
# ============================================================
set -u

STUDENT_NAME="Aditya Devgan"
ROLL_NUMBER="2601060021"

divider() { printf '%s\n' "------------------------------------------------------------"; }

echo "============================================================"
echo "                 SYSTEM INFORMATION REPORT"
echo "============================================================"
printf "Student   : %s\n" "$STUDENT_NAME"
printf "Roll No.  : %s\n" "$ROLL_NUMBER"
printf "Date      : %s\n" "$(date '+%d %B %Y, %H:%M:%S')"
printf "Hostname  : %s\n" "$(hostname)"
divider

# ---------- CPU ----------
if command -v lscpu >/dev/null 2>&1; then
    cpu_model="$(lscpu | awk -F: '/^Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
    cpu_cores="$(lscpu | awk -F: '/^CPU\(s\)/ {gsub(/[ \t]/, "", $2); print $2; exit}')"
else
    cpu_model="$(awk -F: '/model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
    cpu_cores="$(grep -c '^processor' /proc/cpuinfo)"
fi
printf "CPU Model : %s\n" "${cpu_model:-Unknown}"
printf "CPU Cores : %s\n" "${cpu_cores:-Unknown}"
divider

# ---------- Memory ----------
if command -v free >/dev/null 2>&1; then
    read -r mem_total mem_used mem_free <<< "$(free -h | awk '/^Mem:/ {print $2, $3, $4}')"
    printf "Total Memory : %s\n" "$mem_total"
    printf "Used Memory  : %s\n" "$mem_used"
    printf "Free Memory  : %s\n" "$mem_free"
else
    mem_total="$(awk '/MemTotal/ {printf "%.1fGi", $2/1024/1024}' /proc/meminfo)"
    mem_free="$(awk '/MemAvailable/ {printf "%.1fGi", $2/1024/1024}' /proc/meminfo)"
    if [ -z "$mem_free" ]; then
        mem_free="$(awk '/MemFree/ {printf "%.1fGi", $2/1024/1024}' /proc/meminfo)"
    fi
    mem_used="$(awk '/MemTotal/ {t=$2} /MemFree/ {f=$2} /MemAvailable/ {a=$2} END {
        if (a) printf "%.1fGi", (t-a)/1024/1024;
        else if (f) printf "%.1fGi", (t-f)/1024/1024;
        else print "n/a" }' /proc/meminfo)"
    printf "Total Memory : %s\n" "$mem_total"
    printf "Used Memory  : %s\n" "$mem_used"
    printf "Free Memory  : %s\n" "$mem_free"
fi
divider

# ---------- Top 3 processes by CPU ----------
echo "Top 3 processes by CPU usage:"
printf "%-10s %-7s %-6s %s\n" "USER" "PID" "%CPU" "COMMAND"
ps aux | tail -n +2 | sort -k3 -nr | head -n 3 \
    | awk '{printf "%-10s %-7s %-6s %s\n", $1, $2, $3, $11}'
divider

echo "Report generated successfully."
echo "============================================================"
