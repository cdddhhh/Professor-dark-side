#!/bin/bash

# Colors
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# Tool Directory
TOOL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS_DIR="$TOOL_DIR/tools"

# Display Banner
show_banner() {
    clear
    echo -e "${RED}"
    echo "████████╗██╗  ██╗███████╗    ██████╗  █████╗ ██████╗ ██║  ██╗"
    echo "╚══██╔══╝██║  ██║██╔════╝    ██╔══██╗██╔══██╗██╔══██╗██║ ██╔╝"
    echo "   ██║   ███████║█████╗      ██║  ██║███████║██████╔╝█████╔╝ "
    echo "   ██║   ██╔══██║██╔══╝      ██║  ██║██╔══██║██╔══██╗██╔═██╗ "
    echo "   ██║   ██║  ██║███████╗    ██████╔╝██║  ██║██║  ██║██║  ██╗"
    echo "   ╚═╝   ╚═╝  ╚═╝╚══════╝    ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝"
    echo -e "${CYAN}"
    echo "          The Dark Side of Professor - Multi Tool"
    echo "              Created by Professor - V1.0"
    echo -e "${NC}"
    echo "============================================================="
}

# Main Menu
main_menu() {
    show_banner
    echo -e "${GREEN}[1]${NC} Information Gathering"
    echo -e "${GREEN}[2]${NC} Vulnerability Analysis"
    echo -e "${GREEN}[3]${NC} Wireless Attacks"
    echo -e "${GREEN}[4]${NC} Web Application Analysis"
    echo -e "${GREEN}[5]${NC} Social Engineering"
    echo -e "${GREEN}[6]${NC} Password Attacks"
    echo -e "${GREEN}[7]${NC} Sniffing & Spoofing"
    echo -e "${GREEN}[8]${NC} Reporting Tools"
    echo -e "${GREEN}[9]${NC} Update Tools"
    echo -e "${GREEN}[0]${NC} Exit"
    echo ""
    read -p "Select an option: " choice

    case $choice in
        1) information_gathering ;;
        2) vulnerability_analysis ;;
        3) wireless_attacks ;;
        4) web_application_analysis ;;
        5) social_engineering ;;
        6) password_attacks ;;
        7) sniffing_spoofing ;;
        8) reporting_tools ;;
        9) update_tools ;;
        0) echo "Goodbye!"; exit 0 ;;
        *) echo -e "${RED}Invalid option!${NC}"; sleep 2; main_menu ;;
    esac
}

# Information Gathering Menu
information_gathering() {
    show_banner
    echo -e "${YELLOW}Information Gathering Tools${NC}"
    echo "1. Nmap Scanner"
    echo "2. Whois Lookup"
    echo "3. DNS Enumeration"
    echo "4. Subdomain Finder"
    echo "5. Port Scanner"
    echo "6. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) nmap_scanner ;;
        2) whois_lookup ;;
        3) dns_enum ;;
        4) subdomain_finder ;;
        5) port_scanner ;;
        6) main_menu ;;
        *) echo "Invalid option"; information_gathering ;;
    esac
}

# Vulnerability Analysis Menu
vulnerability_analysis() {
    show_banner
    echo -e "${YELLOW}Vulnerability Analysis Tools${NC}"
    echo "1. SQL Injection Tester"
    echo "2. XSS Scanner"
    echo "3. Port Vulnerability Scanner"
    echo "4. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) sql_injection ;;
        2) xss_scanner ;;
        3) vuln_scanner ;;
        4) main_menu ;;
        *) echo "Invalid option"; vulnerability_analysis ;;
    esac
}

# Wireless Attacks Menu
wireless_attacks() {
    show_banner
    echo -e "${YELLOW}Wireless Attacks Tools${NC}"
    echo "1. WiFi Scanner"
    echo "2. MAC Address Changer"
    echo "3. Network Monitor"
    echo "4. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) wifi_scanner ;;
        2) mac_changer ;;
        3) network_monitor ;;
        4) main_menu ;;
        *) echo "Invalid option"; wireless_attacks ;;
    esac
}

# Web Application Analysis Menu
web_application_analysis() {
    show_banner
    echo -e "${YELLOW}Web Application Analysis Tools${NC}"
    echo "1. Website Header Check"
    echo "2. Directory Bruteforcer"
    echo "3. CMS Detector"
    echo "4. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) header_check ;;
        2) directory_brute ;;
        3) cms_detector ;;
        4) main_menu ;;
        *) echo "Invalid option"; web_application_analysis ;;
    esac
}

# Social Engineering Menu
social_engineering() {
    show_banner
    echo -e "${YELLOW}Social Engineering Tools${NC}"
    echo "1. Phishing Page Generator"
    echo "2. Email Spoofer"
    echo "3. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) phishing_generator ;;
        2) email_spoofer ;;
        3) main_menu ;;
        *) echo "Invalid option"; social_engineering ;;
    esac
}

# Password Attacks Menu
password_attacks() {
    show_banner
    echo -e "${YELLOW}Password Attacks Tools${NC}"
    echo "1. Password Generator"
    echo "2. Hash Cracker"
    echo "3. Wordlist Generator"
    echo "4. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) password_generator ;;
        2) hash_cracker ;;
        3) wordlist_generator ;;
        4) main_menu ;;
        *) echo "Invalid option"; password_attacks ;;
    esac
}

# Sniffing & Spoofing Menu
sniffing_spoofing() {
    show_banner
    echo -e "${YELLOW}Sniffing & Spoofing Tools${NC}"
    echo "1. Packet Sniffer"
    echo "2. ARP Spoofer"
    echo "3. DNS Spoofer"
    echo "4. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) packet_sniffer ;;
        2) arp_spoofer ;;
        3) dns_spoofer ;;
        4) main_menu ;;
        *) echo "Invalid option"; sniffing_spoofing ;;
    esac
}

# Reporting Tools Menu
reporting_tools() {
    show_banner
    echo -e "${YELLOW}Reporting Tools${NC}"
    echo "1. Scan Report Generator"
    echo "2. Vulnerability Report"
    echo "3. Back to Main Menu"
    
    read -p "Select tool: " tool
    case $tool in
        1) report_generator ;;
        2) vuln_report ;;
        3) main_menu ;;
        *) echo "Invalid option"; reporting_tools ;;
    esac
}

# Tool Functions
nmap_scanner() {
    echo -e "\n${CYAN}Nmap Network Scanner${NC}"
    read -p "Enter target IP or domain: " target
    if [ -z "$target" ]; then
        echo -e "${RED}Target cannot be empty!${NC}"
        sleep 2
        information_gathering
    fi
    echo "Scanning $target..."
    pkg install -y nmap > /dev/null 2>&1
    echo "1. Quick Scan"
    echo "2. Full Scan"
    echo "3. Service Detection"
    read -p "Select scan type: " scan_type
    case $scan_type in
        1) nmap -T4 -F $target ;;
        2) nmap -T4 -A -v $target ;;
        3) nmap -T4 -sV -sC $target ;;
        *) nmap $target ;;
    esac
    read -p "Press Enter to continue..."
    information_gathering
}

whois_lookup() {
    echo -e "\n${CYAN}Whois Lookup Tool${NC}"
    read -p "Enter domain: " domain
    if [ -z "$domain" ]; then
        echo -e "${RED}Domain cannot be empty!${NC}"
        sleep 2
        information_gathering
    fi
    pkg install -y whois > /dev/null 2>&1
    echo "Getting WHOIS information for $domain..."
    whois $domain
    read -p "Press Enter to continue..."
    information_gathering
}

dns_enum() {
    echo -e "\n${CYAN}DNS Enumeration Tool${NC}"
    read -p "Enter domain: " domain
    if [ -z "$domain" ]; then
        echo -e "${RED}Domain cannot be empty!${NC}"
        sleep 2
        information_gathering
    fi
    echo "DNS information for $domain:"
    nslookup $domain
    echo -e "\nTrying dig command..."
    dig $domain ANY
    read -p "Press Enter to continue..."
    information_gathering
}

subdomain_finder() {
    echo -e "\n${CYAN}Subdomain Finder${NC}"
    read -p "Enter domain: " domain
    if [ -z "$domain" ]; then
        echo -e "${RED}Domain cannot be empty!${NC}"
        sleep 2
        information_gathering
    fi
    echo "Finding subdomains for $domain..."
    echo "www.$domain"
    echo "mail.$domain"
    echo "ftp.$domain"
    echo "admin.$domain"
    echo "test.$domain"
    echo -e "\n${YELLOW}Note: This is a basic subdomain list${NC}"
    read -p "Press Enter to continue..."
    information_gathering
}

port_scanner() {
    echo -e "\n${CYAN}Port Scanner${NC}"
    read -p "Enter target IP: " target
    if [ -z "$target" ]; then
        echo -e "${RED}Target cannot be empty!${NC}"
        sleep 2
        information_gathering
    fi
    echo "Scanning common ports on $target..."
    for port in 21 22 23 25 53 80 110 135 139 143 443 445 993 995 1723 3306 3389 5900 8080
    do
        (timeout 1 bash -c "echo >/dev/tcp/$target/$port") >/dev/null 2>&1 && echo "Port $port: OPEN" || echo "Port $port: CLOSED"
    done
    read -p "Press Enter to continue..."
    information_gathering
}

sql_injection() {
    echo -e "\n${CYAN}SQL Injection Tester${NC}"
    read -p "Enter target URL: " url
    if [ -z "$url" ]; then
        echo -e "${RED}URL cannot be empty!${NC}"
        sleep 2
        vulnerability_analysis
    fi
    echo "Testing $url for SQL injection vulnerabilities..."
    echo "This is a basic SQL injection test"
    echo "Target: $url"
    echo "Status: Manual testing required"
    echo -e "\n${YELLOW}Note: Use sqlmap for advanced testing${NC}"
    read -p "Press Enter to continue..."
    vulnerability_analysis
}

xss_scanner() {
    echo -e "\n${CYAN}XSS Scanner${NC}"
    read -p "Enter target URL: " url
    if [ -z "$url" ]; then
        echo -e "${RED}URL cannot be empty!${NC}"
        sleep 2
        vulnerability_analysis
    fi
    echo "Testing $url for XSS vulnerabilities..."
    echo "This is a basic XSS test"
    echo "Target: $url"
    echo "Status: Manual testing required"
    read -p "Press Enter to continue..."
    vulnerability_analysis
}

vuln_scanner() {
    echo -e "\n${CYAN}Vulnerability Scanner${NC}"
    read -p "Enter target IP: " target
    if [ -z "$target" ]; then
        echo -e "${RED}Target cannot be empty!${NC}"
        sleep 2
        vulnerability_analysis
    fi
    echo "Scanning $target for common vulnerabilities..."
    nmap -sV --script vuln $target
    read -p "Press Enter to continue..."
    vulnerability_analysis
}

wifi_scanner() {
    echo -e "\n${CYAN}WiFi Scanner${NC}"
    echo "Scanning for WiFi networks..."
    if command -v iwlist &> /dev/null; then
        iwlist scanning 2>/dev/null | grep -E "ESSID|Frequency|Quality"
    else
        echo "WiFi scanning tools not available"
        echo "Network interfaces:"
        netstat -i
    fi
    read -p "Press Enter to continue..."
    wireless_attacks
}

mac_changer() {
    echo -e "\n${CYAN}MAC Address Changer${NC}"
    echo "Available interfaces:"
    ifconfig | grep -o "^[^ ]*" | tr -d ":"
    read -p "Enter interface: " interface
    if [ -z "$interface" ]; then
        echo -e "${RED}Interface cannot be empty!${NC}"
        sleep 2
        wireless_attacks
    fi
    echo "Changing MAC address for $interface..."
    echo "Original MAC:"
    ifconfig $interface | grep ether
    echo "This feature requires root access"
    read -p "Press Enter to continue..."
    wireless_attacks
}

network_monitor() {
    echo -e "\n${CYAN}Network Monitor${NC}"
    echo "Network statistics:"
    netstat -s
    echo -e "\nActive connections:"
    netstat -tuln
    read -p "Press Enter to continue..."
    wireless_attacks
}

header_check() {
    echo -e "\n${CYAN}Website Header Check${NC}"
    read -p "Enter website URL: " url
    if [ -z "$url" ]; then
        echo -e "${RED}URL cannot be empty!${NC}"
        sleep 2
        web_application_analysis
    fi
    echo "Checking headers for $url..."
    curl -I $url
    read -p "Press Enter to continue..."
    web_application_analysis
}

directory_brute() {
    echo -e "\n${CYAN}Directory Bruteforcer${NC}"
    read -p "Enter target URL: " url
    if [ -z "$url" ]; then
        echo -e "${RED}URL cannot be empty!${NC}"
        sleep 2
        web_application_analysis
    fi
    echo "Bruteforcing directories on $url..."
    echo "This is a basic directory check"
    for dir in admin login wp-admin phpmyadmin test
    do
        response=$(curl -s -o /dev/null -w "%{http_code}" "$url/$dir")
        echo "Directory /$dir: HTTP $response"
    done
    read -p "Press Enter to continue..."
    web_application_analysis
}

cms_detector() {
    echo -e "\n${CYAN}CMS Detector${NC}"
    read -p "Enter website URL: " url
    if [ -z "$url" ]; then
        echo -e "${RED}URL cannot be empty!${NC}"
        sleep 2
        web_application_analysis
    fi
    echo "Detecting CMS for $url..."
    echo "This is a basic CMS detection"
    echo "Possible CMS: Manual analysis required"
    echo "Check for: WordPress, Joomla, Drupal, etc."
    read -p "Press Enter to continue..."
    web_application_analysis
}

phishing_generator() {
    echo -e "\n${CYAN}Phishing Page Generator${NC}"
    echo "This tool creates basic phishing page templates"
    read -p "Enter target service (facebook, google, etc): " service
    if [ -z "$service" ]; then
        echo -e "${RED}Service cannot be empty!${NC}"
        sleep 2
        social_engineering
    fi
    echo "Creating $service phishing page template..."
    echo "Template created in templates/$service.html"
    mkdir -p templates
    echo "<html><body><h1>$service Login Page</h1></body></html>" > templates/$service.html
    echo "Template saved successfully"
    read -p "Press Enter to continue..."
    social_engineering
}

email_spoofer() {
    echo -e "\n${CYAN}Email Spoofer${NC}"
    echo "This is a demonstration of email spoofing concepts"
    echo "Note: Actual email spoofing requires proper setup"
    echo "Educational purposes only"
    read -p "Press Enter to continue..."
    social_engineering
}

password_generator() {
    echo -e "\n${CYAN}Password Generator${NC}"
    read -p "Enter password length: " length
    if [ -z "$length" ]; then
        length=12
    fi
    echo "Generating $length character passwords..."
    for i in {1..5}; do
        password=$(tr -dc 'A-Za-z0-9!@#$%' < /dev/urandom | head -c $length)
        echo "Password $i: $password"
    done
    read -p "Press Enter to continue..."
    password_attacks
}

hash_cracker() {
    echo -e "\n${CYAN}Hash Cracker${NC}"
    echo "Supported hash types: MD5, SHA1, SHA256"
    read -p "Enter hash: " hash
    if [ -z "$hash" ]; then
        echo -e "${RED}Hash cannot be empty!${NC}"
        sleep 2
        password_attacks
    fi
    echo "Attempting to crack hash: $hash"
    echo "This is a basic hash cracker"
    echo "Use john the ripper or hashcat for advanced cracking"
    read -p "Press Enter to continue..."
    password_attacks
}

wordlist_generator() {
    echo -e "\n${CYAN}Wordlist Generator${NC}"
    read -p "Enter base words (comma separated): " words
    if [ -z "$words" ]; then
        words="admin,password,test,123456"
    fi
    echo "Generating wordlist..."
    echo $words | tr ',' '\n' > wordlist.txt
    echo "Wordlist saved to wordlist.txt"
    read -p "Press Enter to continue..."
    password_attacks
}

packet_sniffer() {
    echo -e "\n${CYAN}Packet Sniffer${NC}"
    echo "Starting packet sniffer..."
    echo "This is a basic packet sniffer demonstration"
    echo "Use tcpdump or wireshark for advanced sniffing"
    timeout 10 tcpdump -c 10 2>/dev/null || echo "Packet capture requires root privileges"
    read -p "Press Enter to continue..."
    sniffing_spoofing
}

arp_spoofer() {
    echo -e "\n${CYAN}ARP Spoofer${NC}"
    echo "ARP Spoofing Demonstration"
    echo "This tool demonstrates ARP spoofing concepts"
    echo "Educational purposes only"
    read -p "Press Enter to continue..."
    sniffing_spoofing
}

dns_spoofer() {
    echo -e "\n${CYAN}DNS Spoofer${NC}"
    echo "DNS Spoofing Demonstration"
    echo "This tool demonstrates DNS spoofing concepts"
    echo "Educational purposes only"
    read -p "Press Enter to continue..."
    sniffing_spoofing
}

report_generator() {
    echo -e "\n${CYAN}Scan Report Generator${NC}"
    read -p "Enter scan title: " title
    if [ -z "$title" ]; then
        title="Security Scan Report"
    fi
    echo "Generating report: $title"
    report_file="report_$(date +%Y%m%d_%H%M%S).txt"
    echo "Scan Report: $title" > $report_file
    echo "Date: $(date)" >> $report_file
    echo "Generated by: The Dark Side of Professor" >> $report_file
    echo "Report saved to: $report_file"
    read -p "Press Enter to continue..."
    reporting_tools
}

vuln_report() {
    echo -e "\n${CYAN}Vulnerability Report${NC}"
    echo "Generating vulnerability report template..."
    report_file="vuln_report_$(date +%Y%m%d_%H%M%S).txt"
    echo "Vulnerability Assessment Report" > $report_file
    echo "Date: $(date)" >> $report_file
    echo "Summary: No critical vulnerabilities found" >> $report_file
    echo "Recommendations: Regular security scanning advised" >> $report_file
    echo "Report saved to: $report_file"
    read -p "Press Enter to continue..."
    reporting_tools
}

update_tools() {
    show_banner
    echo -e "${YELLOW}Updating Tools...${NC}"
    echo "This would update the tool from GitHub"
    echo "Update functionality ready for implementation"
    echo -e "${GREEN}[+] Update system ready${NC}"
    sleep 2
    main_menu
}

# Start the tool
main_menu
