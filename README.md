# Bash Network Scanner 🚀

A simple Linux Bash script that scans a subnet and identifies active (UP) hosts using the ping command.

---

## 📌 Project Description

This project is a mini automation script written in Bash that performs a ping sweep across a network range and displays reachable systems.

It is useful for:
- Network monitoring
- Linux automation practice
- IT Support / DevOps learning
- Cron job automation

---

## ⚙️ Script Explanation (Step by Step)

### 1️⃣ Shebang
```bash
#!/bin/bash
```
Defines Bash as the interpreter for the script.

---

### 2️⃣ Function Definition
```bash
is_alive_ping()
```
Creates a function to check whether an IP address is reachable.

---

### 3️⃣ Ping Command
```bash
ping -c 1 -W 1 "$1" > /dev/null
```

- `-c 1` → Send 1 ping packet  
- `-W 1` → Wait 1 second  
- `$1` → IP address passed to function  
- `> /dev/null` → Hide output

---

### 4️⃣ Exit Status Check
```bash
[ $? -eq 0 ]
```
Checks if ping was successful.

- `0` = Success (Host is UP)

---

### 5️⃣ Loop Through IP Range
```bash
for i in 192.168.56.{1..255}
```
Generates IP addresses from:

```
192.168.56.1 → 192.168.56.255
```

---

### 6️⃣ Background Execution
```bash
is_alive_ping "$i" &
```
Runs ping checks in parallel for faster scanning.

---

## ▶️ How to Run

### Make script executable
```bash
chmod +x ping_scan.sh
```

### Run script
```bash
./ping_scan.sh
```

---

## ✅ Example Output

```
Node with IP: 192.168.56.1 is UP
Node with IP: 192.168.56.10 is UP
```

---

## 🧠 Skills Demonstrated

- Bash scripting
- Linux networking
- Process management
- Automation
- Cron job compatibility
