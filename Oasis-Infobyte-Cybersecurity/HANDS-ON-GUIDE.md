# Hands-On Cybersecurity Tasks - Step by Step Guide
**Hiwot Jewore - Practical Implementation for Interview Confidence**

## 🎯 **Why This Matters**
You need to confidently say "I actually performed network scanning, found vulnerabilities, and analyzed security threats" in interviews. Let's make it real!

## 🔧 **Task 1: Nmap Network Scanning - LIVE EXECUTION**

### **Step 1: Install Nmap**
1. **Download Nmap:**
   - Go to: https://nmap.org/download.html
   - Download "nmap-7.94-setup.exe"
   - Run as Administrator

2. **Installation Checklist:**
   - ✅ Check "Install Npcap" (packet capture)
   - ✅ Check "Register Path" (adds to system PATH)
   - ✅ Complete installation

3. **Verify Installation:**
   ```cmd
   nmap --version
   ```

### **Step 2: Your First Network Scan**
```cmd
# Find your network range first
ipconfig

# Look for "Default Gateway" - usually 192.168.1.1 or 192.168.0.1
# Your network is likely 192.168.1.0/24 or 192.168.0.0/24

# Scan for live hosts on your network
nmap -sn 192.168.1.0/24
```

**What you'll see:**
```
Starting Nmap 7.94
Nmap scan report for 192.168.1.1
Host is up (0.001s latency).
Nmap scan report for 192.168.1.100
Host is up (0.045s latency).
Nmap done: 256 IP addresses (4 hosts up) scanned in 3.2 seconds
```

### **Step 3: Port Scanning Your Router**
```cmd
# Basic port scan of your router
nmap 192.168.1.1

# Service detection scan
nmap -sV 192.168.1.1

# Operating system detection
nmap -O 192.168.1.1
```

**Document what you find:**
- Open ports (22=SSH, 80=HTTP, 443=HTTPS)
- Services running (OpenSSH, lighttpd, etc.)
- OS detection results

### **Step 4: Vulnerability Scanning**
```cmd
# Check for vulnerabilities
nmap --script vuln 192.168.1.1

# HTTP-specific vulnerabilities
nmap --script http-vuln* 192.168.1.1
```

## 🌐 **Task 7: Nikto Web Vulnerability Scanning**

### **Step 1: Install Nikto**
```powershell
# Install via Chocolatey
choco install nikto

# Or download from: https://github.com/sullo/nikto
```

### **Step 2: Scan Your Router's Web Interface**
```cmd
# Basic web vulnerability scan
nikto -h 192.168.1.1

# Comprehensive scan with all checks
nikto -h 192.168.1.1 -C all
```

**What Nikto will find:**
- Missing security headers
- Default files and directories
- Potential vulnerabilities
- Server information disclosure

### **Step 3: Analyze Results**
Document findings like:
- "X-Frame-Options header missing - clickjacking risk"
- "Server version disclosed - information leakage"
- "Default admin page accessible - authentication bypass risk"

## 💉 **Task 9: SQL Injection with DVWA**

### **Step 1: Set Up DVWA**
1. **Download DVWA:**
   - Go to: https://github.com/digininja/DVWA
   - Download ZIP file
   - Extract to web server directory

2. **Install XAMPP (if needed):**
   - Download from: https://www.apachefriends.org/
   - Install Apache + MySQL + PHP

3. **Configure DVWA:**
   - Copy DVWA to htdocs folder
   - Start Apache and MySQL in XAMPP
   - Navigate to http://localhost/DVWA
   - Create database and login

### **Step 2: Perform SQL Injection**
1. **Set Security Level to Low**
2. **Go to SQL Injection page**
3. **Try these inputs:**

```sql
-- Basic injection
1' OR '1'='1

-- Database enumeration
1' UNION SELECT database(), version()--

-- Table discovery
1' UNION SELECT table_name, column_name FROM information_schema.columns--

-- Extract user data
1' UNION SELECT user, password FROM users--
```

### **Step 3: Document Your Findings**
- Screenshot successful injections
- Document extracted data
- Explain the security impact
- Provide remediation recommendations

## 🎤 **Interview Talking Points**

### **What You Actually Did:**
1. **"I performed network reconnaissance using Nmap"**
   - "Discovered X live hosts on the network"
   - "Identified open ports and running services"
   - "Found potential security vulnerabilities"

2. **"I conducted web application security testing with Nikto"**
   - "Identified missing security headers"
   - "Found information disclosure vulnerabilities"
   - "Provided specific remediation recommendations"

3. **"I demonstrated SQL injection attacks on DVWA"**
   - "Successfully extracted database information"
   - "Showed how attackers could access sensitive data"
   - "Recommended parameterized queries as mitigation"

### **Healthcare Security Context:**
- "Applied these techniques to healthcare security scenarios"
- "Considered HIPAA compliance implications"
- "Integrated findings with AWS cloud security best practices"

## 📊 **Results Documentation Template**

### **Nmap Scan Results:**
```
Target: 192.168.1.1
Scan Date: [Date]
Open Ports Found:
- 22/tcp SSH (OpenSSH 7.4)
- 80/tcp HTTP (lighttpd 1.4.45)
- 443/tcp HTTPS (lighttpd 1.4.45)

Security Findings:
- Outdated SSH version detected
- Web interface accessible without authentication
- No critical vulnerabilities found
```

### **Nikto Scan Results:**
```
Target: http://192.168.1.1
Vulnerabilities Found:
- Missing X-Frame-Options header
- Server version disclosure
- Default admin directory accessible

Risk Assessment:
- Medium: Information disclosure
- Low: Clickjacking potential
- Low: Default configuration detected
```

### **SQL Injection Results:**
```
Target: DVWA SQL Injection Module
Successful Attacks:
- Boolean-based blind injection
- Union-based data extraction
- Database enumeration

Data Extracted:
- Database version: MySQL 8.0.30
- User accounts: admin, user1, user2
- Password hashes: [documented securely]
```

## 🚀 **Ready for Action!**

**Your Mission:**
1. Install the tools (30 minutes)
2. Perform the scans (45 minutes)
3. Document results (30 minutes)
4. Practice explaining findings (15 minutes)

**Total Time Investment:** 2 hours for interview-ready hands-on experience!

**You'll confidently say:** "I have practical experience with network security assessment, web vulnerability testing, and penetration testing techniques. Let me walk you through what I discovered..."