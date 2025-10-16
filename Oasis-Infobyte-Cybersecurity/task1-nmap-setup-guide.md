# Task 1: Basic Network Scanning with Nmap
**Oasis Infobyte Cybersecurity Internship**  
**Author:** Hiwot Jewore  
**Task Type:** Practical Hands-On  

---

## 🎯 **Objective**
Learn network reconnaissance and security assessment using Nmap (Network Mapper), one of the most essential tools in cybersecurity. You'll perform network discovery, port scanning, and service detection while documenting findings professionally.

## 🛠 **Step 1: Install Nmap**

### **Windows Installation (Recommended)**
1. **Download Nmap:**
   - Go to: https://nmap.org/download.html
   - Download "Latest stable release self-installer"
   - File: `nmap-7.94-setup.exe` (or latest version)

2. **Installation Process:**
   - Run the installer as Administrator
   - Accept license agreement
   - **IMPORTANT:** Check "Install Npcap" (packet capture library)
   - **IMPORTANT:** Check "Register Path" (adds nmap to system PATH)
   - Complete installation and restart if prompted

3. **Verify Installation:**
   ```cmd
   nmap --version
   nmap --help
   ```

### **Alternative: Chocolatey Installation**
If you have Chocolatey package manager:
```powershell
# Run PowerShell as Administrator
choco install nmap
```

### **Alternative: Winget Installation**
If you have Windows Package Manager:
```cmd
winget install Insecure.Nmap
```

---

## 🎯 **Step 2: Basic Nmap Commands**

### **2.1 Network Discovery**
```bash
# Discover live hosts on your local network
nmap -sn 192.168.1.0/24

# Ping scan to find active devices
nmap -sP 192.168.0.1-254

# Discover hosts with ARP scan (local network)
nmap -PR 192.168.1.0/24
```

### **2.2 Port Scanning**
```bash
# Basic TCP port scan
nmap 192.168.1.1

# Scan specific ports
nmap -p 22,80,443 192.168.1.1

# Scan port ranges
nmap -p 1-1000 192.168.1.1

# Scan all 65535 ports
nmap -p- 192.168.1.1

# Fast scan (top 100 ports)
nmap -F 192.168.1.1
```

### **2.3 Service Detection**
```bash
# Service version detection
nmap -sV 192.168.1.1

# Operating system detection
nmap -O 192.168.1.1

# Aggressive scan (OS, version, scripts, traceroute)
nmap -A 192.168.1.1

# Script scanning for vulnerabilities
nmap --script vuln 192.168.1.1
```

### **2.4 Stealth Scanning**
```bash
# SYN stealth scan (default)
nmap -sS 192.168.1.1

# TCP connect scan
nmap -sT 192.168.1.1

# UDP scan
nmap -sU 192.168.1.1

# Null scan (advanced evasion)
nmap -sN 192.168.1.1
```

---

## 🏠 **Step 3: Safe Practice Environment**

### **3.1 Legal and Ethical Guidelines**
⚠️ **CRITICAL:** Only scan networks you own or have explicit permission to test!

**Safe Targets for Practice:**
1. **Your Own Network:** Router, personal devices
2. **Intentionally Vulnerable VMs:** Metasploitable, DVWA
3. **Online Practice Labs:** TryHackMe, HackTheBox
4. **Localhost:** 127.0.0.1 (your own computer)

### **3.2 Recommended Practice Targets**
```bash
# Scan your own computer (always safe)
nmap localhost
nmap 127.0.0.1

# Scan your router (if you own the network)
nmap 192.168.1.1
nmap 192.168.0.1

# Scan Scanme.org (official Nmap test server)
nmap scanme.nmap.org
```

---

## 📊 **Step 4: Practical Exercises**

### **Exercise 1: Local Network Discovery**
**Objective:** Map your home/office network

```bash
# 1. Find your IP address and network range
ipconfig
# Look for "Default Gateway" and your IP

# 2. Discover all devices on your network
nmap -sn 192.168.1.0/24
# Replace with your actual network range

# 3. Document findings
# Create a network map with device IPs and types
```

**Expected Results:**
- Router/Gateway IP
- Your computer IP
- Other devices (phones, smart TVs, printers, etc.)

### **Exercise 2: Port Scanning Analysis**
**Objective:** Analyze services running on your router

```bash
# 1. Basic port scan of your router
nmap 192.168.1.1

# 2. Service detection scan
nmap -sV 192.168.1.1

# 3. Comprehensive scan
nmap -A 192.168.1.1
```

**Analysis Questions:**
- What ports are open?
- What services are running?
- Are there any unexpected services?
- What security implications exist?

### **Exercise 3: Vulnerability Assessment**
**Objective:** Check for common vulnerabilities

```bash
# 1. Run vulnerability scripts
nmap --script vuln 192.168.1.1

# 2. Check for specific vulnerabilities
nmap --script http-vuln* 192.168.1.1

# 3. SSL/TLS security check
nmap --script ssl-enum-ciphers -p 443 target.com
```

---

## 📝 **Step 5: Documentation Template**

### **Nmap Scan Report Template**
```
NETWORK SECURITY ASSESSMENT REPORT
Date: [Current Date]
Analyst: Hiwot Jewore
Target: [IP Address/Network Range]
Scan Type: [Discovery/Port Scan/Vulnerability Assessment]

EXECUTIVE SUMMARY:
[Brief overview of findings]

METHODOLOGY:
[Nmap commands used]

FINDINGS:
1. Network Discovery Results:
   - Total hosts discovered: X
   - Active services identified: Y
   - Potential security concerns: Z

2. Port Scan Results:
   [Table of open ports, services, versions]

3. Vulnerability Assessment:
   [List of identified vulnerabilities with severity]

RECOMMENDATIONS:
[Security improvements and remediation steps]

TECHNICAL DETAILS:
[Raw nmap output and detailed analysis]
```

---

## 🎯 **Step 6: Advanced Techniques**

### **6.1 Output Formats**
```bash
# Save results in multiple formats
nmap -oA scan_results 192.168.1.1
# Creates: scan_results.nmap, scan_results.xml, scan_results.gnmap

# XML output for further analysis
nmap -oX results.xml 192.168.1.1

# Grepable output for scripting
nmap -oG results.gnmap 192.168.1.1
```

### **6.2 Timing and Performance**
```bash
# Timing templates (0=slowest, 5=fastest)
nmap -T4 192.168.1.1

# Custom timing
nmap --min-rate 1000 --max-rate 5000 192.168.1.1

# Parallel scanning
nmap --min-parallelism 10 --max-parallelism 50 192.168.1.1
```

### **6.3 Evasion Techniques**
```bash
# Fragment packets
nmap -f 192.168.1.1

# Decoy scanning
nmap -D RND:10 192.168.1.1

# Source port spoofing
nmap --source-port 53 192.168.1.1

# Random data length
nmap --data-length 25 192.168.1.1
```

---

## 🔍 **Step 7: Analysis and Reporting**

### **7.1 Interpreting Results**
**Port States:**
- **Open:** Service actively accepting connections
- **Closed:** Port accessible but no service listening
- **Filtered:** Firewall/filter blocking access
- **Unfiltered:** Accessible but state unknown
- **Open|Filtered:** Cannot determine if open or filtered

**Service Information:**
- Version numbers indicate potential vulnerabilities
- Default configurations may have security weaknesses
- Unnecessary services increase attack surface

### **7.2 Security Assessment**
**Risk Evaluation:**
- **Critical:** Remote code execution vulnerabilities
- **High:** Authentication bypass, privilege escalation
- **Medium:** Information disclosure, DoS potential
- **Low:** Minor configuration issues

**Common Findings:**
- Outdated software versions
- Default credentials
- Unnecessary services running
- Weak encryption protocols
- Missing security patches

---

## 📚 **Additional Resources**

### **Nmap Documentation**
- Official Nmap Book: https://nmap.org/book/
- Nmap Scripting Engine: https://nmap.org/nsedoc/
- Nmap Cheat Sheet: https://www.stationx.net/nmap-cheat-sheet/

### **Practice Environments**
- Metasploitable 2: Intentionally vulnerable Linux
- DVWA: Damn Vulnerable Web Application
- VulnHub: Vulnerable VMs for practice
- TryHackMe: Online cybersecurity training

### **Legal Resources**
- Computer Fraud and Abuse Act (CFAA)
- Penetration Testing Execution Standard (PTES)
- OWASP Testing Guide
- NIST Cybersecurity Framework

---

## ✅ **Completion Checklist**

- [ ] Nmap installed and verified
- [ ] Network discovery performed
- [ ] Port scanning completed
- [ ] Service detection analyzed
- [ ] Vulnerability assessment conducted
- [ ] Results documented professionally
- [ ] Security recommendations provided
- [ ] Report formatted and ready for submission

---

**Next Task:** Task 7 - Vulnerability Scanning with Nikto
**Estimated Time:** 4-6 hours for complete analysis and documentation
**Skills Gained:** Network reconnaissance, security assessment, technical reporting