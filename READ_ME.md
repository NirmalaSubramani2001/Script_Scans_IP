# Linux Disk Monitoring & Log Cleanup Automation 🚀

This project is a simple Bash automation script that monitors disk usage, generates a system report, and cleans old log files automatically.

It is designed as a beginner-friendly Linux automation mini project for IT Support / DevOps practice.

---

## 📌 Project Overview

The script performs the following tasks:

✅ Creates a log directory if it does not exist  
✅ Generates a disk usage report  
✅ Deletes old log files automatically  
✅ Creates a sample log file (simulation)  
✅ Saves results into a report file  

---

## ⚙️ Script Explanation (Step by Step)

### 1️⃣ Shebang
```bash
#!/bin/bash
```
Specifies that the script runs using the Bash shell.

---

### 2️⃣ Variables
```bash
LOG_DIR="$HOME/project_logs"
REPORT="$HOME/disk_report.txt"
DATE=$(date)
```

- `LOG_DIR` → Directory storing log files
- `REPORT` → Output report file
- `DATE` → Current system date and time

---

### 3️⃣ Create Log Directory
```bash
mkdir -p $LOG_DIR
```
Creates directory if it doesn't exist.

`-p` prevents error if folder already exists.

---

### 4️⃣ Write Report Header
```bash
echo "===== Disk Report =====" > $REPORT
echo "Date: $DATE" >> $REPORT
```

- `>` creates/overwrites file
- `>>` appends content

---

### 5️⃣ Check Disk Usage
```bash
df -h >> $REPORT
```

Displays disk usage in human-readable format:

- Disk size
- Used space
- Available space

---

### 6️⃣ Delete Old Logs
```bash
find $LOG_DIR -name "*.log" -mtime +3 -delete
```

Explanation:

- `find` → search files
- `*.log` → log files only
- `-mtime +3` → older than 3 days
- `-delete` → remove files automatically

---

### 7️⃣ Create Sample Log File
```bash
touch $LOG_DIR/sample_$(date +%F).log
```

Creates a new log file with today's date.

Example:
```
sample_2026-02-21.log
```

---

### 8️⃣ Completion Message
```bash
echo "Automation Completed" >> $REPORT
```

Adds final status message to report.

---

## ▶️ How to Run

### Make script executable
```bash
chmod +x disk_monitor.sh
```

### Execute script
```bash
./disk_monitor.sh
```

---

## 📄 Example Report Output

```
===== Disk Report =====
Date: Fri Feb 21
Disk Usage:
Filesystem      Size  Used Avail Use%
/dev/sda1        50G   10G   37G  22%
Automation Completed
```

---

## 🧠 Skills Demonstrated

- Bash scripting
- Linux file management
- Disk monitoring
- Log rotation concepts
- Automation scripting
- System administration basics

---

## 👩‍💻 Author

Linux Automation Mini Project created for learning and practice.
