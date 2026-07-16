#!/bin/bash

# ===== Colors =====
# Define color codes for terminal output formatting
RED='\033[0;31m'
BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
PURPLE='\033[0;35m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color / Reset color

# ===== Banner =====
# Function to display the tool's banner/logo
Banner() {
	clear # Clear the terminal screen

	echo -e "${RED}"
	cat << "EOF"
                                                                           
 ██████▒   ████████  ██████▒    ▒████▒   ████████  ██████▒   ██   ███  ████████  ██████▒  
 ███████▓  ████████  ███████▓  ▒██████   ████████  ███████▓  ██  ▓██   ████████  ███████▓ 
 ██   ▒██  ██        ██   ▒██  ██▒  ▒█   ██        ██   ▒██  ██ ▒██▒   ██        ██   ▒██ 
 ██    ██  ██        ██    ██  ██        ██        ██    ██  ██░██▒    ██        ██    ██ 
 ██   ▒██  ██        ██   ▒██  ███▒      ██        ██   ▒██  █████     ██        ██   ▒██ 
 ███████░  ███████   ███████▒  ▒█████▒   ███████   ███████▒  █████     ███████   ███████▒ 
 ███████░  ███████   ██████▓    ░█████▒  ███████   ██████▓   █████▒    ███████   ██████▓  
 ██   ▒██  ██        ██  ▓██░      ▒███  ██        ██  ▓██░  ██▒▒██    ██        ██  ▓██░ 
 ██    ██  ██        ██   ██▓        ██  ██        ██   ██▓  ██  ██▓   ██        ██   ██▓ 
 ██   ▒██  ██        ██   ▒██  █▒░  ▒██  ██        ██   ▒██  ██  ▒██   ██        ██   ▒██ 
 ████████  ████████  ██    ██▒ ███████▒  ████████  ██    ██▒ ██   ██▓  ████████  ██    ██▒
 ██████▓   ████████  ██    ███ ░█████▒   ████████  ██    ███ ██   ▒██  ████████  ██    ███
                                                                                  
EOF
	echo -e "${NC}"

	offset="          " # Define spacing offset for alignment

	echo ""
	echo -e "${offset}${PURPLE}╭──────────────────────────────────────────────╮${NC}"
	echo -e "${offset}${PURPLE}│${NC} ${RED}${BOLD}Berserker Scan:${NC}                              ${PURPLE}│${NC}"
	echo -e "${offset}${PURPLE}│${NC}  Version : v1                                ${PURPLE}│${NC}"
	echo -e "${offset}${PURPLE}│${NC}  Author  : Ardx_Mx                           ${PURPLE}│${NC}"
	echo -e "${offset}${PURPLE}│${NC}  GitHub  :  https://github.com/ARDX-Art      ${PURPLE}│${NC}"
	echo -e "${offset}${PURPLE}╰──────────────────────────────────────────────╯${NC}"
	echo ""
}
# ===== Utils =====
# Display a loading animation with dots
Proccesing () {
	echo -ne "${PURPLE}Proccesing"
	for i in {1..3}; do
		echo -ne "."
		sleep 0.3 # Pause for 0.3 seconds between dots
	done
	echo -e "${NC}"
}

# Display error message for invalid IP or domain
ipError () {
	echo -e "${RED}[!] Error: Invalid IP or Domain${NC}"
}

# Prompt user to enter target IP or domain and store it
getIP () {
	echo -ne "${YELLOW}[?] Enter IP/Domain: ${NC}"
	read -r target
}

# Pause execution and wait for user to press Enter
pause() {
	echo -ne "${YELLOW}"
	read -rp "Press Enter to continue..."
	echo -ne "${NC}"
}

# Display the current target
targetShow() {
    echo -e "${YELLOW}target: $target${NC}"
}

# ===== Simple Scan =====
# Fast scan using Nmap with -F flag (top ports only)
SimpleScan () {
	while true; do
		clear
        getIP # Get target from user
        echo -e "${RED}${BOLD}\n[-] target: $target\n${NC}"
		echo -e "${GREEN}=== Simple Scan ===${NC}"
		echo "[1] Start Scan"
		echo "[2] Back"

		echo -ne "${YELLOW}[?] Choose: ${NC}"
		read choice

		if [[ -z "$choice" ]]; then
			echo "[!] Please choose an option"
			continue
		elif [[ $choice == '1' ]]; then
			clear
			Proccesing
            
			echo -e "${BLUE}[+] Running Simple Scan...\n${NC}"
			nmap -F "$target" # Run fast scan on target
			pause
		elif [[ $choice == '2' ]]; then
			break # Exit the loop and go back
		else
			ipError
			pause
		fi
	done
}

# ===== Stealth Scan =====
# SYN stealth scan using sudo nmap -sS
StealthScan () {
	while true; do
		clear
		echo -e "${GREEN}=== Stealth Scan (SYN) ===${NC}"
		echo "[1] Start Scan"
		echo "[2] Back"

		echo -ne "${YELLOW}[?] Choose: ${NC}"
		read choice

		if [[ -z "$choice" ]]; then
			echo "[!] Please choose an option"
			continue
		elif [[ $choice == "1" ]]; then
			clear
			getIP # Get target from user
			Proccesing
			echo -e "${BLUE}[+] Running Stealth Scan...${NC}"
			sudo nmap -sS "$target" # Run SYN stealth scan (requires sudo)
			pause
		elif [[ $choice == "2" ]]; then
			break
		else
			ipError
			pause
		fi
	done
}

# ===== Evasion Scan =====
# Various evasion techniques to avoid detection
EvasionScan () {
	while true; do
		clear
		echo -e "${GREEN}=== Evasion Scan ===${NC}"
		echo "[1] Fragmentation (-f)"
		echo "[2] Decoy Scan (-D)"
		echo "[3] Skip Host Discovery (-Pn)"
		echo "[4] Use ALL (Not Recommended)"
		echo "[5] Back"

		echo -ne "${YELLOW}[?] Choose option: ${NC}"
		read choice

		if [[ -z "$choice" ]]; then
			echo "[!] Please choose an option"
			continue
		fi

		if [[ $choice == "5" ]]; then
			break # Go back to main menu
		fi

		clear
		getIP # Get target from user
		Proccesing

		case $choice in
			1)
				echo -e "${BLUE}[+] Running Fragmentation Scan...\n${NC}"
				nmap -f --mtu 8 "$target" # Fragment packets to evade firewalls
				;;
			2)
				echo -e "${BLUE}[+] Running Decoy Scan...\n${NC}"
				nmap -D RND:3 "$target" # Use random decoy IP addresses
				;;
			3)
				echo -e "${BLUE}[+] Running No-Ping Scan...\n${NC}"
				nmap -Pn "$target" # Skip host discovery (assume host is up)
				;;
			4)
				echo -e "${RED}[!] Heavy Evasion Scan (Slow)${NC}"
				sudo nmap -f --mtu 8 -D RND:3 "$target" # Combine all evasion techniques
				;;
			*)
				ipError
				;;
		esac

		pause
	done
}



# ===== OS Detection ======
# Detect operating system using Nmap -O flag
osDetection () {
    clear
    getIP # Get target from user
    Proccesing
    while true; do
        echo -e "${GREEN}=== OS-Detection ===\n${NC}"
        echo -e "${YELLOW}target: $target${NC}"
        echo "[1] Start Scan"
        echo "[2] Back"
        echo -ne "[?] Choose: "
        read choice

        if [[ -z $choice ]];then
            echo "Please Choose one"
            continue
        fi
        if [[ $choice == "2" ]];then
            break # Go back to main menu
        fi
        clear

        case $choice in 
            1) 
                echo -e "[+] Running OS Detection...\n"
                nmap -O "$target" # OS detection scan
                ;;
            *)
                ipError
                ;;
        esac
    done
            

}


#macChanger every 5s
# Function to change MAC address periodically
#macChanger every 5s

macChanger (){
    mac_loop() {

    trap "echo -e '\nStopped. Returning...'; return 0" SIGINT

    while true; do
        sudo macchanger -r "$interface"
        echo -e "\nPress Ctrl+C to go back"
        sleep 4
    done
}

    clear
    while true; do
        echo -e "${GREEN}=== Mac-Changer ===${NC}\n"
        echo "[1] Change mac (Every 5s)"
        echo "[2] Back"
        echo -e "[?] Choose: "
        read choice
        if [[ -z $choice ]];then
            echo "Please Chose one"
            continue
        fi
        if [[ $choice == "2" ]]; then
            break
        fi

        clear

        case $choice in
            1)
                ip a
                while true; do
                    echo -e "\nChoose your interface: "
                    read interface
                    if [[ -z $interface ]];then
                        echo -e "Please choose interface\n"
                        continue
                    fi
                    Proccesing
                    mac_loop
                    break  # Added this break to exit interface loop and return to menu
                done
                ;;
                    
            *)
                echo "Error Interface"
                ;;
        esac
    done
}


# ===== Manual Scan =====
# Build custom Nmap command step by step
ManualScan () {

    option=() # Array to store Nmap options
    clear
    getIP # Get target from user

    while true; do
        clear
        echo -e "${GREEN}=== Manual Scan ===${NC}"
        echo -e "${YELLOW}Target:${NC} $target"
        echo ""
        echo "[1] Add Scan Type"
        echo "[2] Add Ports"
        echo "[3] Add Scripts"
        echo "[4] Add Evasion"
        echo "[5] Show Current Scan"
        echo "[6] Reset Options"
        echo "[7] Run Scan"
        echo "[8] Back"

        echo -ne "${YELLOW}[?] Choose: ${NC}"
        read choice

        if [[ -z $choice ]]; then
            echo "[!] Please Choose one"
            pause
            continue
        fi

        case $choice in

        # ===== Scan Type =====
        # Add scan type option (-sS, -sT, -sU, -A)
        1)
            clear
            echo -e "${GREEN}=== Scan Type ===${NC}"
            echo "[1] Stealth Scan (-sS)"
            echo "[2] TCP Scan (-sT)"
            echo "[3] UDP Scan (-sU)"
            echo "[4] Aggressive Scan (-A)"

            read -rp "[?] Choose: " opt

            case $opt in 
                1) option+=('-sS'); echo -e "${GREEN}[+] Added -sS${NC}" ;;
                2) option+=('-sT'); echo -e "${GREEN}[+] Added -sT${NC}" ;;
                3) option+=('-sU'); echo -e "${GREEN}[+] Added -sU${NC}" ;;
                4) option+=('-A');  echo -e "${GREEN}[+] Added -A${NC}" ;;
                *) echo -e "${RED}[!] Invalid${NC}" ;;
            esac
            pause
            ;;

        # ===== Ports =====
        # Add port scanning options (-F, -p-, or custom ports)
        2)
            clear
            echo -e "${GREEN}=== Ports ===${NC}"
            echo "[1] Top Ports (-F)"
            echo "[2] All Ports (-p-)"
            echo "[3] Custom Ports"

            read -rp "[?] Choose: " opt

            case $opt in 
                1) option+=('-F'); echo -e "${GREEN}[+] Added -F${NC}" ;;
                2) option+=('-p-'); echo -e "${GREEN}[+] Added -p-${NC}" ;;
                3) 
                    read -rp "Enter ports (ex: 443,22): " ports
                    #remove spaces with | tr -d ' '
                    ports=$(echo "$ports" | tr -d ' ') # Remove any spaces from input
                    option+=('-p' "$ports")
                    echo -e "${GREEN}[+] Added ports: $ports${NC}"
                    ;;
                *) echo -e "${RED}[!] Invalid${NC}" ;;
            esac
            pause
            ;;

        # ===== Scripts =====
        # Add NSE script options (default, vuln, safe, or custom)
        3)
            clear
            echo -e "${GREEN}=== Scripts ===${NC}"
            echo "[1] Default"
            echo "[2] Vuln"
            echo "[3] Safe"
            echo "[4] Manual"

            read -rp "[?] Choose: " opt

            case $opt in 
                1) option+=("--script=default"); echo -e "${GREEN}[+] Added default scripts${NC}" ;;
                2) option+=("--script=vuln"); echo -e "${GREEN}[+] Added vuln scripts${NC}" ;;
                3) option+=("--script=safe"); echo -e "${GREEN}[+] Added safe scripts${NC}" ;;
                4)
                    read -rp "Script name: " scriptManual
                    option+=("--script=$scriptManual")
                    echo -e "${GREEN}[+] Added script: $scriptManual${NC}"
                    ;;
                *) echo -e "${RED}[!] Invalid${NC}" ;;
            esac
            pause
            ;;

        # ===== Evasion =====
        # Add evasion techniques (-f, -D, -Pn)
        4)
            clear
            echo -e "${GREEN}=== Evasion ===${NC}"
            echo "[1] Fragmentation (-f)"
            echo "[2] Decoy (-D RND:3)"
            echo "[3] Skip Ping (-Pn)"
            echo "[4] All"

            read -rp "[?] Choose: " opt

            case $opt in 
                1) option+=('-f'); echo -e "${GREEN}[+] Added -f${NC}" ;;
                2) option+=('-D' 'RND:3'); echo -e "${GREEN}[+] Added Decoy${NC}" ;;
                3) option+=('-Pn'); echo -e "${GREEN}[+] Added -Pn${NC}" ;;
                4) option+=("-f" "-D" "RND:3" "-Pn"); echo -e "${GREEN}[+] Added Full Evasion${NC}" ;;
                *) echo -e "${RED}[!] Invalid${NC}" ;;
            esac
            pause
            ;;

        # ===== Show =====
        # Display the current command that will be executed
        5)
            clear
            echo -e "${GREEN}=== Current Scan ===${NC}"
            echo ""
            printf "nmap "
            printf "%s " "${option[@]}"
            printf "%s\n" "$target"
            pause
            ;;

        # ===== Reset =====
        # Clear all selected options
        6)
            option=() # Reset the options array
            echo -e "${RED}[!] Options Cleared${NC}"
            pause
            ;;

        # ===== Run =====
        # Execute the built Nmap command
        7)
            clear
            echo -e "${GREEN}=== Final Command ===${NC}"
            printf "nmap "
            printf "%s " "${option[@]}"
            printf "%s\n" "$target"

            read -rp "Run scan? (y/n): " confirm
            if [[ $confirm == "y" ]]; then
                Proccesing
                nmap "${option[@]}" "$target" # Run Nmap with all collected options
                pause
            fi
            ;;

        # ===== Back =====
        8)
            break # Exit back to main menu
            ;;

        *)
            echo -e "${RED}[!] Invalid option${NC}"
            pause
            ;;
        esac
    done
}

# === Scripts ===
# NSE script scanning menu
scriptScans () {

    clear
    getIP # Get target from user
    while true; do
        echo -e "=== Script Menu ===\n"
        targetShow # Display current target
        echo -e "[1] Default Script"
        echo -e "[2] Vuln Script"
        echo -e "[3] Safe Script"
        echo -e "[4] Manual script (from nmap)"
        echo -e "[5] Back"
        echo -e "[?] Choose: "
        read choice
        if [[ -z $choice ]];then
            echo -e "Please Choose one\n"
            continue
        fi
        if [[ $choice == "5" ]];then
            break # Go back to main menu
        fi
        Proccesing
        clear
        case $choice in
            1)
                echo -e "${BLUE}[+] Running Default Script...\n${NC}"
                nmap --script=default $target # Run default NSE scripts
                ;;
            2)
                echo "${BLUE}[+] Running Vuln Script...\n${NC}"
                nmap --script=vuln $target # Run vulnerability detection scripts
                ;;
            3)
                echo "${BLUE}[+] Running Safe Script...\n${NC}"
                nmap --script=safe $target # Run safe (non-intrusive) scripts
                ;;
            4)
                echo -e "[1] Show Scripts (nmap)"
                echo -e "[2] Type script (nmap)"
                echo -e "[?] Choose: "
                read choiceS

                if [[ -z $choiceS ]];then
                    echo "Please choose one"
                    continue
                fi
                
                Proccesing
                clear
                case $choiceS in
                    1)
                        # List all available Nmap scripts
                        cd /usr/share/nmap/scripts && ls
                        echo "\nPress Ctrl+C back to scripts"
                        trap "echo -e '\nStopped. Returning to menu...'; scriptScans" SIGINT
                        ;;
                    2)
                        while true; do
                            # Run a custom script by name
                            echo -e "Enter script: "
                            read -e entryScript
                            if [[ -z $entryScript ]];then
                                echo -e "Please Enter a script\n"
                                continue
                            fi
                            nmap --script "$entryScript" $target # Run specific script

                        done
                        ;;
                    *)
                        echo "Error script"
                        ;;
                esac
                ;;
                
            *)
                echo "Error choice"
                ;;
        esac
    done
}


# ===== Main Menu =====
# Main menu function that displays all available scan types
ScansTypes () {
	while true; do
		Banner # Display the banner
		echo -e "${GREEN}${BOLD}=== Main Menu ===${NC}"
		echo "[1] Simple Scan"
		echo "[2] Stealth Scan (SYN)"
		echo "[3] Evasion Scan"
        echo "[4] OS Detection"
        echo "[5] Scripts Scan"
        echo "[6] Manual Scan"
        echo "[7] Mac Changer (every 5s)"
		echo "[8] Exit"

		echo -ne "${YELLOW}[?] Choose your scan: ${NC}"
		read choice

		if [[ -z "$choice" ]]; then
			echo "[!] Please choose an option"
			continue
		fi

		# Call the appropriate function based on user choice
		case $choice in
			1) Proccesing; SimpleScan ;;    # Fast port scan
			2) Proccesing; StealthScan ;;  # SYN stealth scan
			3) Proccesing; EvasionScan ;;  # Evasion techniques
            4) Proccesing; osDetection ;;  # OS fingerprinting
            5) Proccesing; scriptScans ;;  # NSE script scanning
            6) Proccesing; ManualScan ;;   # Custom command builder
            7) Proccesing; macChanger ;;   # MAC address randomizer
			8) echo -e "${GREEN}GoodBye 👋${NC}"; exit ;; # Exit the program
			*) echo "[!] Invalid option" ;;
		esac
	done
}

# ===== Run =====
# Start the program by calling the main menu function
ScansTypes