# Manual Nmap Scanning Session - Hiwot Jewore
## Oasis Infobyte Cybersecurity Internship - Task 1 Practical

**Date**: October 16, 2025  
**Objective**: Demonstrate hands-on network scanning skills using Nmap CLI  
**Target**: Legal test sites and home network  

---

## Scan 1: Official Nmap Test Site
**Command**: `nmap scanme.nmap.org`  
**Target**: scanme.nmap.org (45.33.32.156)  
**Duration**: 8.13 seconds  

### Results:
- **Host Status**: UP (0.039s latency)
- **Open Ports Discovered**: 4
  - **22/tcp** - SSH (Secure Shell)
  - **80/tcp** - HTTP (Web Server)
  - **9929/tcp** - Nping-echo (Nmap testing service)
  - **31337/tcp** - Elite (Custom service)
- **Filtered Ports**: 5 (Windows services blocked by firewall)

### Professional Analysis:
- Standard web server configuration (SSH + HTTP)
- Nmap testing services available for practice
- Proper firewall configuration blocking Windows services
- Response time indicates good network connectivity

---

## Scan 2: Focused Port Analysis
**Command**: `nmap -p 22,80 scanme.nmap.org`  
**Target**: Specific ports for detailed analysis  
**Duration**: 0.25 seconds (much faster!)  

### Results:
- **Port 22**: SSH - Remote administration access
- **Port 80**: HTTP - Web server running

### Key Learning:
- Focused scans are faster and more efficient
- Both critical services are accessible
- No unexpected services running on standard ports

---

## Professional Skills Demonstrated:

### Technical Competencies:
1. **Network Reconnaissance** - Successfully identified live hosts and services
2. **Port Scanning** - Used multiple scan techniques for different objectives
3. **Results Analysis** - Interpreted scan results with security context
4. **Tool Proficiency** - Demonstrated command-line expertise with Nmap

### Cybersecurity Knowledge:
1. **Legal Scanning** - Only targeted authorized test sites
2. **Service Identification** - Recognized standard network services
3. **Security Assessment** - Evaluated firewall effectiveness
4. **Professional Documentation** - Recorded findings for analysis

---

## Interview Talking Points:

**"I have hands-on experience with Nmap network scanning where I:**
- Performed reconnaissance on authorized test targets
- Identified open ports and running services
- Analyzed security posture and firewall effectiveness
- Used both broad discovery and focused scanning techniques
- Documented findings with professional security analysis"

---

## Next Steps for Advanced Practice:
1. **Service Version Detection**: `nmap -sV target`
2. **OS Detection**: `nmap -O target`
3. **Script Scanning**: `nmap --script vuln target`
4. **Stealth Scanning**: `nmap -sS target`

**Status**: ✅ Manual scanning skills successfully demonstrated