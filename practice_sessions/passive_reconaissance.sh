#!/bin/bash

#to assign variables
TARGET="tryhackme.com"
DATE=$(date)
echo "what is your name"
read ANALYST

#To print headers
echo "==========================================================="
echo "    PASSIVE RECONAISSANCE ON TRYHACKME.COM  "
echo "==========================================================="
echo ""
echo "TARGET: $TARGET"
echo "DATE: $DATE"
echo "ANALYST:$ANALYST"


#Function determination and calling


whois_finding() {
             REGISTRAR=$(whois "$TARGET" | grep -E -i "registrar:|creation date:|name servers:")
             echo "======================================="
             echo "            WHOISFINDINGS                 "
             echo "======================================="
             echo " REGISTRAR DETAILS :$REGISTRAR"
}
 
echo ""
echo ""
echo ""

dns_finding() {
             echo "========================================"
             echo "              DNSFINDINGS                    "
             echo "========================================"
             MAIN_IP=$(dig "$TARGET" A +short )
             MAIL_SERVER=$(dig "$TARGET" MX +short)
             EMAIL_SECURITY=$(dig "$TARGET" TXT +short)
             
             echo " Server IP addresss: $MAIN_IP"
             echo ""
             echo "Mail Server: $MAIL_SERVER"
             echo ""
             echo "Email security: $EMAIL_SECURITY"             
}
echo ""
echo ""
echo ""



subdomains_found() {
                  echo "======================================="
                  echo "          SUBDOMAINS FOUND               "
                  echo "======================================="
                  SB_DOMAINS=$(subfinder -d  "$TARGET"  )
                  echo "$SB_DOMAINS"
}
echo ""
echo ""
echo ""


google_dork_links() {
                  echo "========================================"
                  echo "          GOOGLE DORK LINKS                "
                  echo "========================================"
                  echo "site:$TARGET:"
                  echo "site:$TARGET filetype:pdf"
                  echo "site:$TARGET inurl:login"
                  echo "intitle site:$TARGET"
}

echo ""
echo ""
echo ""




risk_assessment() {
    echo ""
    echo "--- 8. RISK ASSESSMENT (CREDENTIAL HARVESTING) ---"
    echo "Question: What could an attacker do with this information?"
    echo ""
    echo "My Review:"
    echo "  This assessment shows how easily public information can be weaponized into a credential harvesting campaign. "
    echo "  An attacker sitting back and collecting public records can easily identify our key authentication points. "
    echo "  Finding subdomains like 'remote' or 'login' tells an adversary exactly where our employees log in from outside the office. "
    echo "  They will immediately target these portals with password spraying attacks, hoping to guess weak employee passwords. "
    echo "  At the same time, seeing our MX records allows them to build custom phishing templates to steal user login details. "
    echo "  If they use Google Dorking and discover older text files or logs, they might find hardcoded API keys or setup passwords. "
    echo "  This means an attacker could gain valid credentials without ever needing to launch an active exploit or malware payload. "
    echo "  Once they have a single set of valid credentials, they can log in completely undetected as a legitimate user. "
    echo "  We need to enforce Multi-Factor Authentication (MFA) on all discovered portals to mitigate this risk immediately. "
    echo "  We also need to make sure our login portals don't leak internal system details to unauthorized visitors. "
}


whois_finding
dns_finding
subdomain_found
google_dork_links
risk_assessment
