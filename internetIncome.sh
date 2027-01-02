#!/bin/bash

##################################################################################
# Author: engageub                                                               #
# Description: This script lets you earn passive income by sharing your internet #
# connection. It also supports multiple proxies, multiple IPs and multiple VPNs. #
# Script Name: Internet Income (Supports Proxies)                                #
# Script Link: https://github.com/engageub/InternetIncome                        #
# DISCLAIMER: This script is provided "as is" and without warranty of any kind.  #
# The author makes no warranties, express or implied, that this script is free of#
# errors, defects, or suitable for any particular purpose. The author shall not  #
# be liable for any damages suffered by any user of this script, whether direct, #
# indirect, incidental, consequential, or special, arising from the use of or    #
# inability to use this script or its documentation, even if the author has been #
# advised of the possibility of such damages.                                    #
##################################################################################

######### DO NOT EDIT THE CODE BELOW UNLESS YOU KNOW WHAT YOU ARE DOING  #########
# Colours
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[0;33m"
NOCOLOUR="\033[0m"

# Folders
adnade_data_folder="adnadedata"
bitping_data_folder="bitping-data"
chrome_data_folder="chromedata"
chrome_profile_data="chromeprofiledata"
custom_chrome_data_folder="custom-chrome-data"
custom_firefox_data_folder="custom-firefox-data"
earnapp_data_folder="earnappdata"
firefox_data_folder="firefoxdata"
firefox_profile_data="firefoxprofiledata"
idlepay_data_folder="idlepay-data"
mysterium_data_folder="mysterium-data"
netyield_data_folder="netyield-data"
proxybasexyz_data_folder="proxybasexyz-data"
router_data_folder="router-data"
titan_data_folder="titan-data"
traffmonetizer_data_folder="traffmonetizerdata"
urnetwork_data_folder="urnetwork-data"
wipter_data_folder="wipter-data"

# File names
adnade_containers_file="adnadecontainers.txt"
adnade_file="adnade.txt"
antgain_file="antgain.txt"
banner_file="banner.jpg"
chrome_containers_file="chromecontainers.txt"
chrome_profile_zipfile="chromeprofiledata.zip"
connection_state_file="connection_state.txt"
container_names_file="containernames.txt"
custom_chrome_file="custom_chrome.txt"
custom_firefox_file="custom_firefox.txt"
dns_resolver_file="resolv.conf"
dnscrypt_config_file="dns-config.toml"
dnscrypt_google_config_file="dns-config-google.toml"
dnscrypt_cloudflare_config_file="dns-config-cloudflare.toml"
dnscrypt_proxy_idlepay="dnscrypt_proxy_idlepay"
dnscrypt_proxy_urnetwork="dnscrypt_proxy_urnetwork"
earn_fm_config_file="earnfm_config.json"
earnapp_file="earnapp.txt"
ebesucher_file="ebesucher.txt"
firefox_containers_file="firefoxcontainers.txt"
firefox_profile_zipfile="firefoxprofiledata.zip"
generate_device_ids_file="generateDeviceIds.sh"
hev_binary_file="hev-socks5-tunnel-bin"
hev_dnscrypt_file="dnscrypt-proxy-hev"
hev_hickory_dns_apk_file="hickory-dns-hev.apk"
hev_libgcc_apk_file="libgcc-hev.apk"
hickory_dns_config_file="hickory-dns-config.toml"
hickory_dns_cloudflare_config_file="hickory-dns-config-cloudflare.toml"
hickory_dns_google_config_file="hickory-dns-config-google.toml"
idlepay_proxies_file="idlepay_proxies.txt"
iptables_apk_file="iptables.apk"
libmnl_apk_file="libmnl.apk"
libnftnl_apk_file="libnftnl.apk"
multi_ip_file="multi_ips.txt"
mysterium_file="mysterium.txt"
networks_file="networks.txt"
process_id_file="process.pid"
properties_file="properties.conf"
proxies_file="proxies.txt"
proxybasexyz_proxies_file="proxybasexyz_proxies.txt"
proxyrack_file="proxyrack.txt"
restart_file="restart.sh"
router_ips_file="router_ips.txt"
router_script_file="router.sh"
subnets_file="subnets.txt"
tun2socks_binary_file="tun2socks-bin"
tun2socks_dnscrypt_file="dnscrypt-proxy-tun2socks"
tun2socks_hickory_dns_apk_file="hickory-dns-tun2socks.apk"
tun2socks_libgcc_apk_file="libgcc-tun2socks.apk"
uprock_file="uprock.txt"
ur_data_proxies_file="$urnetwork_data_folder/data-proxy/.urnetwork/proxy"
ur_proxies_file="ur_proxies.txt"
vpns_file="vpns.txt"

# Arrays
required_files=($banner_file $generate_device_ids_file $properties_file $restart_file)
files_to_be_removed=($adnade_containers_file $adnade_file $chrome_containers_file $chrome_profile_zipfile $connection_state_file $container_names_file $custom_chrome_file $custom_firefox_file $dns_resolver_file $dnscrypt_config_file $dnscrypt_google_config_file $dnscrypt_cloudflare_config_file $dnscrypt_proxy_idlepay $dnscrypt_proxy_urnetwork $earn_fm_config_file $ebesucher_file $firefox_containers_file $firefox_profile_zipfile $hev_binary_file $hev_dnscrypt_file $hev_hickory_dns_apk_file $hev_libgcc_apk_file $hickory_dns_config_file $hickory_dns_cloudflare_config_file $hickory_dns_google_config_file $idlepay_proxies_file $iptables_apk_file $libmnl_apk_file $libnftnl_apk_file $mysterium_file $networks_file $process_id_file $proxybasexyz_proxies_file $router_script_file $subnets_file $tun2socks_binary_file $tun2socks_dnscrypt_file $tun2socks_hickory_dns_apk_file $tun2socks_libgcc_apk_file $uprock_file $ur_data_proxies_file $ur_proxies_file)
folders_to_be_removed=($adnade_data_folder $chrome_data_folder $chrome_profile_data $earnapp_data_folder $firefox_data_folder $firefox_profile_data $router_data_folder)
back_up_folders=($bitping_data_folder $custom_chrome_data_folder $custom_firefox_data_folder $idlepay_data_folder $mysterium_data_folder $netyield_data_folder $proxybasexyz_data_folder $titan_data_folder $traffmonetizer_data_folder $urnetwork_data_folder $wipter_data_folder)
back_up_files=($antgain_file $earnapp_file $proxyrack_file)
restricted_ports=(1 7 9 11 13 15 17 19 20 21 22 23 25 37 42 43 53 69 77 79 87 95 101 102 103 104 109 110 111 113 115 117 119 123 135 137 139 143 161 179 389 427 465 512 513 514 515 526 530 531 532 540 548 554 556 563 587 601 636 993 995 1719 1720 1723 2049 3659 4045 5060 5061 6000 6566 6665 6666 6667 6668 6669 6697 10080)

# Flags
container_pulled=false
docker_in_docker_detected=false
router_created=false

# Honeygain device limit
HONEYGAIN_DEVICE_LIMIT=10
honeygain_count=0

# Images already checked for existing direct-connection containers in this run (asked only once per image)
declare -A checked_images

# Mysterium and ebesucher first port
mysterium_first_port=2000
ebesucher_first_port=3000
adnade_first_port=4000
uprock_first_port=6100
custom_firefox_first_port=5000
custom_chrome_first_port=7000

# Initial Octet for multi IP
first_octet=192
second_octet=168
third_octet=32

# Versions
GLUETUN_VERSION="v3.37.0"
HEVSOCKS_VERSION="2.21.0"
TUN2PROXY_VERSION="v0.8.10"
TUN2SOCKS_VERSION="v2.7.0"

# Images that never take part in the direct-connection check (name check only)
skip_check_images=(
  "ghcr.io/heiher/hev-socks5-tunnel:*"
  "ghcr.io/tun2proxy/tun2proxy:*"
  "xjasonlyu/tun2socks:*"
  "qmcgaw/gluetun:*"
  "docker:cli"
  "alpine:*"
  "ghcr.io/nicholas-fedor/watchtower:*"
)

# Use banner if exists
if [ -f "$banner_file" ]; then
  for _ in {1..3}; do
    for color in "${RED}" "${GREEN}" "${YELLOW}"; do
      clear
      echo -e "$color"
      cat "$banner_file"
      sleep 0.5
    done
  done
  echo -e "${NOCOLOUR}"
fi

# Generate device Ids
generate_device_ids() {
  if [ "$GENERATE_DEVICE_ID" = true ]; then
    echo "Waiting 30 seconds before generating device Ids"
    sleep 30
    sudo bash $generate_device_ids_file
  fi
}

# Check for open ports
check_open_ports() {
  local first_port=$1

  # Check if current Port is open
  port_is_open() {
    local port_to_check=$1
    if command -v lsof &>/dev/null; then
      sudo lsof -i :$port_to_check >/dev/null 2>&1
    elif [ -e /dev/tcp/localhost ]; then
      { timeout 1 bash -c "echo > /dev/tcp/localhost/$port_to_check" > /dev/null; } 2>/dev/null
    else
      nc -z localhost $port_to_check  > /dev/null 2>&1
    fi
  }

  # Find the next available port
  while true; do
    if [[ ! " ${restricted_ports[@]} " =~ " $first_port " ]]; then
      if port_is_open "$first_port"; then
        first_port=$((first_port+1))
      else
        break
      fi
    else
      first_port=$((first_port+1))
    fi
  done

  echo $first_port
}

# Check if a subnet is in use
is_subnet_in_use() {
  local subnet=$1
  local tables=("filter" "nat" "mangle" "raw" "security")

  # Iterate over each table and check for the subnet
  for table in "${tables[@]}"; do
    if sudo iptables -t "$table" -L -v -n 2>/dev/null | grep -q "$subnet"; then
      return 0  # Subnet is in use
    fi
  done

  return 1  # Subnet is not in use
}

# Find the next available subnet
find_next_available_subnet() {
  while true; do

    # Increment the third octet, and handle overflow
    ((third_octet++))
    if [ $third_octet -gt 255 ]; then
      third_octet=0
      ((second_octet++))
    fi

    # Increment the second octet, and handle overflow
    if [ $second_octet -gt 255 ]; then
      second_octet=0
      ((first_octet++))
    fi

    # Handle overflow for first octet
    if [ $first_octet -gt 255 ]; then
      echo -e "${RED}Exceeded IP address range. Exiting..${NOCOLOUR}"
      exit 1
    fi

    next_subnet="$first_octet.$second_octet.$third_octet.0/24"
    if ! is_subnet_in_use "$next_subnet"; then
      echo "$next_subnet"
      return 0
    fi
  done
}

# Check if a docker network with name already exists
check_network_exists() {
  local network_name="$1"
  # Validate input
  if [ -z "$network_name" ]; then
    echo -e "${RED}Error: network_name is required. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Check if network exists
  if sudo docker inspect --type network "$network_name" >/dev/null 2>&1; then
    echo -e "${RED}A network with name $network_name already exists. Exiting..${NOCOLOUR}"
    exit 1
  else
    # Append to networks file
    echo "$network_name" | tee -a "$networks_file"
  fi
}

# Check if a container with name already exists
# Usage: check_container_exists <container_name> [image] [has_network_flag]
# If image is given AND has_network_flag is not "true", any running container on the
# default bridge network using that image is listed and deleted only after confirmation.
# If the new container has any --network flag (container:, multi, net, none, host, bridge),
# the direct-connection scan is skipped entirely.
check_container_exists() {
  local container_name="$1"
  local image="$2"
  local has_network_flag="${3:-false}"

  # Validate input
  if [ -z "$container_name" ]; then
    echo -e "${RED}Error: container_name is required. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Check if container exists
  if sudo docker inspect --type container "$container_name" >/dev/null 2>&1; then
    echo -e "${RED}A container with name $container_name already exists. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Only scan for existing direct-connection containers when the NEW container
  # is started without any --network flag (i.e. Docker's default bridge).
  if [ "$has_network_flag" != true ] && [ -n "$image" ] && [[ -z "${checked_images[$image]}" ]]; then
    # Remember the image so the prompt is not shown again for the next containers of the same image
    checked_images["$image"]=1
    local matched_names=()
    local matched_images=()
    local cname container_image
    while IFS='|' read -r cname container_image; do
      [[ -z "$cname" ]] && continue
      # Skip containers created by the current run
      [[ "$cname" == *"$UNIQUE_ID"* ]] && continue
      matched_names+=("$cname")
      matched_images+=("$container_image")
    done < <(sudo docker ps --filter "ancestor=$image" --filter "network=bridge" --format '{{.Names}}|{{.Image}}')

    if [ ${#matched_names[@]} -gt 0 ]; then
      echo -e "${YELLOW}The following existing direct-connection containers were found:${NOCOLOUR}"
      local idx
      for idx in "${!matched_names[@]}"; do
        echo -e "${YELLOW}  Name:${NOCOLOUR} ${matched_names[$idx]} ${YELLOW}Image:${NOCOLOUR} ${matched_images[$idx]}"
      done
      echo -e "${YELLOW}Do you want to delete these containers? (yes/no)${NOCOLOUR}"
      echo -e "${YELLOW}You have 60 seconds to respond. If there is no response within 60 seconds, the script will continue and skip container deletion.${NOCOLOUR}"
      local choice=""
      read -r -t 60 choice </dev/tty
      if [ $? -ne 0 ]; then
        echo -e "${RED}No response within 60 seconds. Continuing and skipping container deletion.${NOCOLOUR}"
      else
        case "$choice" in
          yes|y|Y)
            for cname in "${matched_names[@]}"; do
              echo -e "${YELLOW}Deleting container $cname..${NOCOLOUR}"
              sudo docker rm -f "$cname"
              echo -e "${GREEN}Deleted container $cname successfully.${NOCOLOUR}"
            done
            ;;
          no|n|N)
            echo -e "${YELLOW}Skipping container deletion.${NOCOLOUR}"
            ;;
          *)
            echo -e "${RED}Invalid response. Skipping container deletion.${NOCOLOUR}"
            ;;
        esac
      fi
    fi
  fi
  # Append container name to tracking file
  echo "$container_name" | tee -a "$container_names_file"
}

# Validate proxies format
validate_proxies() {
  local lineno=0
  local proxy
  while IFS= read -r proxy || [[ -n "$proxy" ]]; do
    ((lineno++))
    [[ -z "$proxy" || "$proxy" == \#* ]] && continue
    local valid=false
    # Strip whitespace
    proxy=$(echo "$proxy" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    # Must have a protocol
    if echo "$proxy" | grep -qE "^[a-zA-Z0-9+-]+://"; then
      local protocol="${proxy%%://*}"
      protocol=$(echo "$protocol" | tr '[:upper:]' '[:lower:]')
      local rest="${proxy#*://}"
      # Split on last @ to handle special chars (including @) in passwords
      local hostport credentials
      if echo "$rest" | grep -q "@"; then
        hostport="${rest##*@}"
        credentials="${rest%@*}"
      else
        hostport="$rest"
        credentials=""
      fi
      # Validate host:port
      if echo "$hostport" | grep -qE "^[a-zA-Z0-9._-]+:[0-9]{1,5}$"; then
        local port="${hostport##*:}"
        if (( port >= 1 && port <= 65535 )); then
          case "$protocol" in
            http)
              [[ -z "$credentials" ]] && valid=true
              if [[ -n "$credentials" ]]; then
                local user="${credentials%%:*}"
                local pass="${credentials#*:}"
                [[ -n "$user" && "$credentials" == *":"* && -n "$pass" ]] && valid=true
              fi
              ;;
            socks4|socks4a)
              [[ -z "$credentials" || -n "$credentials" ]] && valid=true
              ;;
            socks5|socks5h)
              [[ -z "$credentials" ]] && valid=true
              if [[ -n "$credentials" ]]; then
                local user="${credentials%%:*}"
                local pass="${credentials#*:}"
                [[ -n "$user" && "$credentials" == *":"* && -n "$pass" ]] && valid=true
              fi
              ;;
            ss)
              if [[ -n "$credentials" ]]; then
                local method="${credentials%%:*}"
                local pass="${credentials#*:}"
                [[ -n "$method" && "$credentials" == *":"* && -n "$pass" ]] && valid=true
                echo "$credentials" | grep -qE "^[A-Za-z0-9+/=]+$" && valid=true
              fi
              ;;
          esac
        fi
      fi
    fi
    if [[ "$valid" == false ]]; then
      echo -e "${RED}Error: Invalid proxy format on line ${lineno}: '${proxy}'${NOCOLOUR}"
      echo -e "${RED}Expected: protocol://host:port or protocol://user:password@IP:PORT (Valid protocols: http, socks4, socks4a, socks5, socks5h, ss)${NOCOLOUR}"
      rm -f $process_id_file
      exit 1
    fi
  done < "$proxies_file"
}

# Validate multi-IPs format
validate_multi_ips() {
  local lineno=0
  local entry
  while IFS= read -r entry || [[ -n "$entry" ]]; do
    ((lineno++))
    [[ -z "$entry" || "$entry" == \#* ]] && continue
    local valid=false
    # Strip whitespace
    entry=$(echo "$entry" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    # Validate IPv4 address
    if echo "$entry" | grep -qE "^([0-9]{1,3}\.){3}[0-9]{1,3}$"; then
      local IFS='.'
      read -r o1 o2 o3 o4 <<< "$entry"
      if (( o1 <= 255 && o2 <= 255 && o3 <= 255 && o4 <= 255 )); then
        valid=true
      fi
    # Validate IPv6 address
    elif echo "$entry" | grep -qE "^([0-9a-fA-F]{0,4}:){2,7}[0-9a-fA-F]{0,4}$"; then
      valid=true
    fi
    if [[ "$valid" == false ]]; then
      echo -e "${RED}Error: Invalid IP format on line ${lineno}: '${entry}'${NOCOLOUR}"
      echo -e "${RED}Expected: IPv4 (e.g. 192.168.1.1) or IPv6 (e.g. 2001:db8::1)${NOCOLOUR}"
      rm -f $process_id_file
      exit 1
    fi
  done < "$multi_ip_file"
}

# Validate VPNs file format
validate_vpns() {
  local lineno=0 entry valid error_msg single double i ch escaped key value vol mount_val mount_type bad_type kv k token mount_invalid raw first last
  local bind_src_pattern='(^|,)(src|source)=("[^"]*"|'"'"'[^'"'"']*'"'"'|\$\{?[a-zA-Z_][a-zA-Z0-9_]*\}?[^ ,]*|\.{1,2}/[^ ,]*|/[^,]+)'
  local dst_pattern='(^|,)(dst|destination|target)=("[^"]*"|'"'"'[^'"'"']*'"'"'|\$\{?[a-zA-Z_][a-zA-Z0-9_]*\}?[^ ,]*|/[^,]+)'
  local var_vol_pattern='^\$\{?[a-zA-Z_][a-zA-Z0-9_]*\}?[^ ]*:/'
  local full_var_vol_pattern='^\$\{?[a-zA-Z_][a-zA-Z0-9_]*\}?[^ ]*:/[^:]+(:([a-zA-Z]+)(,[a-zA-Z]+)*)?$'
  local sq_val_pattern='^'"'"'([^'"'"'\\]|\\.)*'"'"'$'
  local dq_val_pattern='^"([^"\\]|\\.)*"$'
  local either_quoted_pattern='^'"'"'([^'"'"'\\]|\\.)*'"'"'$|^"([^"\\]|\\.)*"$'
  local token_pattern='\-\-mount[= ][^ ]+|\-e [^= ]+='"'"'([^'"'"'\\]|\\.)*'"'"'|\-e [^= ]+="([^"\\]|\\.)*"|\-e [^= ]+=[^ ]*|\-v ('"'"'[^'"'"']*'"'"'|"[^"]*"|[^ ]+)'
  local line_struct_pattern
  line_struct_pattern=$(printf "%s" \
    '^((' \
    '-e [^= ]+=' \
    "('[^'\\\\]*(?:\\\\.[^'\\\\]*)*'" \
    '|"[^"\\]*(?:\\.[^"\\]*)*"' \
    "|[^'\" ][^ ]*" \
    '|[^ ]?)' \
    '|-v ' \
    "('[^']*'" \
    '|"[^"]*"|[^ ]+)' \
    '|--mount[= ][^ ]+)' \
    '( (?=-))?)+$')
  while IFS= read -r entry || [[ -n "$entry" ]]; do
    ((lineno++))
    entry=$(echo "$entry" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    [[ -z "$entry" || "$entry" == \#* ]] && continue
    valid=true; error_msg=""
    single=0; double=0; escaped=0
    for (( i=0; i<${#entry}; i++ )); do
      ch="${entry:$i:1}"
      if [[ "$escaped" -eq 1 ]]; then escaped=0; continue; fi
      if [[ "$ch" == "\\" ]]; then escaped=1; continue; fi
      if [[ "$ch" == "'" && "$double" -eq 0 ]]; then (( single = single == 0 ? 1 : 0 ))
      elif [[ "$ch" == '"' && "$single" -eq 0 ]]; then (( double = double == 0 ? 1 : 0 )); fi
    done
    if [[ "$single" -eq 1 ]]; then valid=false; error_msg="Unclosed single quote — every opening ' must have a matching closing '"
    elif [[ "$double" -eq 1 ]]; then valid=false; error_msg="Unclosed double quote — every opening \" must have a matching closing \""; fi
    if [[ "$valid" == true ]] && ! echo "$entry" | grep -qE "^(-e [^=]+=|-v |--mount[ =])"; then
      valid=false; error_msg="Line must start with '-e KEY=VALUE', '-v', or '--mount' — no other content allowed"
    fi
    if [[ "$valid" == true ]] && ! echo "$entry" | grep -qP "$line_struct_pattern"; then
      valid=false; error_msg="Line contains invalid content — only '-e KEY=VALUE', '-v', and '--mount' tokens are allowed"
    fi
    if [[ "$valid" == true ]]; then
      while IFS= read -r token; do
        token=$(echo "$token" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
        [[ -z "$token" ]] && continue
        if echo "$token" | grep -qE "^-e "; then
          key=$(echo "$token" | sed "s/^-e //;s/=.*//")
          value=$(echo "$token" | sed "s/^-e [^=]*=//")
          if ! echo "$key" | grep -qE "^[a-zA-Z_][a-zA-Z0-9_]*$"; then valid=false; error_msg="Invalid env var name '${key}' — must start with a letter or underscore, followed by letters, digits, or underscores"; break; fi
          if [[ -z "$value" ]]; then valid=false; error_msg="Empty value for '${key}' — a value must be provided"; break; fi
          if echo "$value" | grep -qE "^(''|\"\")$"; then valid=false; error_msg="Empty quoted value for '${key}' — quotes must contain a non-empty value"; break; fi
          if echo "$value" | grep -qE "^'" && ! echo "$value" | grep -qP "$sq_val_pattern"; then valid=false; error_msg="Malformed single-quoted value for '${key}' — ensure all inner single quotes are escaped with \\'"; break; fi
          if echo "$value" | grep -qE '^"' && ! echo "$value" | grep -qP "$dq_val_pattern"; then valid=false; error_msg="Malformed double-quoted value for '${key}' — ensure all inner double quotes are escaped with \\\""; break; fi
          if echo "$value" | grep -qE "^['\"]" && ! echo "$value" | grep -qP "$either_quoted_pattern"; then valid=false; error_msg="Mismatched quotes for '${key}' — value starts with a quote but does not properly close it"; break; fi
          if echo "$value" | grep -qE " " && ! echo "$value" | grep -qP "$either_quoted_pattern"; then valid=false; error_msg="Value for '${key}' contains spaces but is not quoted — use: -e ${key}='your value'"; break; fi
        elif echo "$token" | grep -qE "^-v "; then
          raw=$(echo "$token" | sed "s/^-v //")
          first="${raw:0:1}"; last="${raw: -1}"
          if [[ ("$first" == "'" && "$last" == "'") || ("$first" == '"' && "$last" == '"') ]]; then vol="${raw:1:${#raw}-2}"; else vol="$raw"; fi
          local valid_opts="(ro|rw|z|Z|shared|slave|private|rprivate|rshared|rslave)"
          if [[ -z "$vol" ]]; then valid=false; error_msg="Empty volume path after '-v' — a path must be provided"; break; fi
          if echo "$vol" | grep -qE "^/" && echo "$vol" | grep -q ":"; then
            if ! echo "$vol" | grep -qE "^/[^:]+:/[^:]+(:(${valid_opts}(,${valid_opts})*)?)?$"; then valid=false; error_msg="Invalid bind mount '${vol}' — expected: /host/path:/container/path[:ro|rw|z|Z|shared|...]"; break; fi
          elif echo "$vol" | grep -qE "^/"; then
            : # anonymous volume
          elif echo "$vol" | grep -qE "^[a-zA-Z0-9_.-]+:/"; then
            if ! echo "$vol" | grep -qE "^[a-zA-Z0-9_.-]+:/[^:]+(:(${valid_opts}(,${valid_opts})*)?)?$"; then valid=false; error_msg="Invalid named volume '${vol}' — expected: volumename:/container/path[:opts]"; break; fi
          elif echo "$vol" | grep -qP "$var_vol_pattern"; then
            if ! echo "$vol" | grep -qP "$full_var_vol_pattern"; then valid=false; error_msg="Invalid variable volume '${vol}' — expected: \$VAR:/container/path[:opts]"; break; fi
          else
            valid=false; error_msg="Invalid -v format '${vol}' — expected /host:/container, volumename:/container, \$VAR:/container, or /container/path"; break
          fi
        elif echo "$token" | grep -qE "^--mount"; then
          mount_val=$(echo "$token" | sed 's/^--mount[= ]//')
          if [[ -z "$mount_val" ]]; then valid=false; error_msg="Empty value after '--mount' — key=value pairs must be provided"; break; fi
          if ! echo "$mount_val" | grep -qP "$dst_pattern"; then valid=false; error_msg="--mount missing required destination — use: dst=, destination=, or target=/container/path (quoted values also accepted)"; break; fi
          if echo "$mount_val" | grep -qE "(^|,)type=" && ! echo "$mount_val" | grep -qE "(^|,)type=(bind|volume|tmpfs)"; then
            bad_type=$(echo "$mount_val" | grep -oE "(^|,)type=[^,]+" | grep -oE "[^=]+$")
            valid=false; error_msg="Unknown --mount type '${bad_type}' — valid types: bind, volume, tmpfs"; break
          fi
          mount_type=$(echo "$mount_val" | grep -oE "(^|,)type=(bind|volume|tmpfs)" | grep -oE "(bind|volume|tmpfs)")
          if [[ "$mount_type" == "bind" ]] && ! echo "$mount_val" | grep -qP "$bind_src_pattern"; then
            valid=false; error_msg="--mount type=bind missing required source — use: src= or source=/host/path (or \$VAR/path, quoted values also accepted)"; break
          fi
          if [[ "$mount_type" == "tmpfs" ]] && echo "$mount_val" | grep -qE "(^|,)(src|source)="; then
            valid=false; error_msg="--mount type=tmpfs must not have a source — tmpfs has no host path"; break
          fi
          mount_invalid=false
          while IFS= read -r kv; do
            k=$(echo "$kv" | cut -d= -f1)
            if ! echo "$k" | grep -qE "^(type|src|source|dst|destination|target|readonly|ro|volume-nocopy|bind-propagation|bind-recursive|volume-subpath|tmpfs-size|tmpfs-mode|consistency)$"; then
              valid=false; error_msg="Unknown --mount key '${k}' — valid keys: type, src/source, dst/destination/target, readonly, bind-propagation, tmpfs-size, tmpfs-mode, etc."; mount_invalid=true; break
            fi
          done < <(echo "$mount_val" | tr ',' '\n')
          [[ "$mount_invalid" == true ]] && break
        fi
      done < <(echo "$entry" | grep -oP "$token_pattern")
    fi
    if [[ "$valid" == false ]]; then
      echo -e "${RED}Error: Invalid VPN config on line ${lineno}: '${entry}'${NOCOLOUR}"
      rm -f $process_id_file
      echo -e "${RED}Reason: ${error_msg}${NOCOLOUR}"
      echo -e "${RED}Valid format examples:${NOCOLOUR}"
      echo -e "${RED}  -e VPN_TYPE=openvpn -e OPENVPN_USER=myuser -e OPENVPN_PASSWORD=mypass${NOCOLOUR}"
      echo -e "${RED}  -e VPN_TYPE=openvpn -e OPENVPN_USER='myuser' -e OPENVPN_PASSWORD='my\\'pass'${NOCOLOUR}"
      echo -e "${RED}  -e VPN_TYPE=openvpn -e OPENVPN_USER=\"myuser\" -e OPENVPN_PASSWORD=\"my\\\"pass\"${NOCOLOUR}"
      echo -e "${RED}  -e SERVER_COUNTRIES='Isle of Man' -v /host/path:/container/path:ro${NOCOLOUR}"
      echo -e "${RED}  -v 'config:/container/path' or -v \$VAR:/container/path${NOCOLOUR}"
      echo -e "${RED}  --mount type=bind,source=/host/path,target=/container/path,readonly${NOCOLOUR}"
      echo -e "${RED}  --mount type=bind,source=\"\$PWD/dns_file\",target=\"/etc/resolv.conf\",readonly${NOCOLOUR}"
      echo -e "${RED}  --mount type=volume,src=gluetun_data,dst=/gluetun${NOCOLOUR}"
      echo -e "${RED}  --mount type=tmpfs,dst=/tmp,tmpfs-size=104857600${NOCOLOUR}"
      exit 1
    fi
  done < "$vpns_file"
}

# Download a file into the current folder using the docker:cli image, so wget is not needed on the host.
# BusyBox wget has no -4 option, so IPv6 is disabled in the helper container.
# Usage: download_file <url> <output_file>
download_file() {
  local url="$1" output_file="$2"
  sudo docker run --rm $DNS_VOLUME --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --mount type=bind,source=$PWD,target=/output docker:cli sh -c 'for attempt in 1 2 3; do wget -q -O "/output/$2" "$1" && exit 0; done; exit 1' sh "$url" "$output_file"
}

# Create DNScrypt config
create_dnscrypt_config() {
  # Default to enabled if not already set
  local cache_enabled="${USE_DNS_CACHE:-true}"
  local log_level=0
  if [[ "$ENABLE_LOGS" != true ]]; then
    log_level=6
  fi
  cat > "$dnscrypt_config_file" <<-EOF
listen_addresses = ['127.0.0.1:53']
server_names = ['google1', 'google2', 'cloudflare1', 'cloudflare2']
log_level = ${log_level}
cache = ${cache_enabled}
cache_size = 4096
max_clients = 500
block_ipv6 = true
[static]
  [static.google1]
  stamp = 'sdns://AgcAAAAAAAAABzguOC40LjQABzguOC40LjQKL2Rucy1xdWVyeQ'
  [static.google2]
  stamp = 'sdns://AgcAAAAAAAAABzguOC44LjgABzguOC44LjgKL2Rucy1xdWVyeQ'
  [static.cloudflare1]
  stamp = 'sdns://AgcAAAAAAAAABzEuMS4xLjEABzEuMS4xLjEKL2Rucy1xdWVyeQ'
  [static.cloudflare2]
  stamp = 'sdns://AgcAAAAAAAAABzEuMC4wLjEABzEuMC4wLjEKL2Rucy1xdWVyeQ'
EOF
}

# Create two DNScrypt configs: Google on 127.0.0.1:55 and Cloudflare on 127.0.0.1:56
create_dnscrypt_separate_config() {
  # Default to enabled if not already set
  local cache_enabled="${USE_DNS_CACHE:-true}"
  local log_level=0
  if [[ "$ENABLE_LOGS" != true ]]; then
    log_level=6
  fi
  cat > "$dnscrypt_google_config_file" <<-EOF
listen_addresses = ['127.0.0.1:55']
server_names = ['google1', 'google2']
log_level = ${log_level}
cache = ${cache_enabled}
cache_size = 4096
max_clients = 500
block_ipv6 = true
[static]
  [static.google1]
  stamp = 'sdns://AgcAAAAAAAAABzguOC40LjQABzguOC40LjQKL2Rucy1xdWVyeQ'
  [static.google2]
  stamp = 'sdns://AgcAAAAAAAAABzguOC44LjgABzguOC44LjgKL2Rucy1xdWVyeQ'
EOF
  cat > "$dnscrypt_cloudflare_config_file" <<-EOF
listen_addresses = ['127.0.0.1:56']
server_names = ['cloudflare1', 'cloudflare2']
log_level = ${log_level}
cache = ${cache_enabled}
cache_size = 4096
max_clients = 500
block_ipv6 = true
[static]
  [static.cloudflare1]
  stamp = 'sdns://AgcAAAAAAAAABzEuMS4xLjEABzEuMS4xLjEKL2Rucy1xdWVyeQ'
  [static.cloudflare2]
  stamp = 'sdns://AgcAAAAAAAAABzEuMC4wLjEABzEuMC4wLjEKL2Rucy1xdWVyeQ'
EOF
}

# Create two Hickory DNS DoH configs: Google on 127.0.0.1:55 and Cloudflare on 127.0.0.1:56
create_hickory_dns_separate_config() {
  cat > "$hickory_dns_google_config_file" <<-EOF
listen_addrs_ipv4 = ["127.0.0.1"]
listen_port = 55
[[zones]]
zone = "."
zone_type = "External"
[zones.stores]
type = "forward"
[[zones.stores.name_servers]]
ip = "8.8.4.4"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "8.8.4.4", path = "/dns-query" }
[[zones.stores.name_servers]]
ip = "8.8.8.8"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "8.8.8.8", path = "/dns-query" }
EOF
  cat > "$hickory_dns_cloudflare_config_file" <<-EOF
listen_addrs_ipv4 = ["127.0.0.1"]
listen_port = 56
[[zones]]
zone = "."
zone_type = "External"
[zones.stores]
type = "forward"
[[zones.stores.name_servers]]
ip = "1.1.1.1"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "1.1.1.1", path = "/dns-query" }
[[zones.stores.name_servers]]
ip = "1.0.0.1"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "1.0.0.1", path = "/dns-query" }
EOF
}

# Create Hickory DNS config
create_hickory_dns_config() {
  cat > "$hickory_dns_config_file" <<-EOF
listen_addrs_ipv4 = ["127.0.0.1"]
listen_port = 53
[[zones]]
zone = "."
zone_type = "External"
[zones.stores]
type = "forward"
[[zones.stores.name_servers]]
ip = "8.8.4.4"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "8.8.4.4", path = "/dns-query" }
[[zones.stores.name_servers]]
ip = "8.8.8.8"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "8.8.8.8", path = "/dns-query" }
[[zones.stores.name_servers]]
ip = "1.1.1.1"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "1.1.1.1", path = "/dns-query" }
[[zones.stores.name_servers]]
ip = "1.0.0.1"
[[zones.stores.name_servers.connections]]
port = 443
protocol = { type = "https", server_name = "1.0.0.1", path = "/dns-query" }
EOF
}

# Download apk files with the tunnel image that will install them, by overriding its entrypoint.
# Both hev-socks5-tunnel and tun2socks images are Alpine based, so apk fetches packages that match
# the Alpine release and architecture of that image, and no separate Alpine image is needed.
# Docker pulls the image automatically if it is not present. The files are copied to the current folder.
# The helper container mounts the same resolver file used by the tunnel containers (via $DNS_VOLUME),
# so DNS goes through the configured resolver instead of the host's.
# Usage: download_apks <image> <package:output_file> [<package:output_file> ...]
download_apks() {
  local image="$1"
  shift
  # The container has no package index, so update it before fetching
  local spec package output_file fetch_cmd="set -e; apk update --quiet; mkdir -p /tmp/apks"
  for spec in "$@"; do
    package="${spec%%:*}"
    output_file="${spec##*:}"
    echo -e "${YELLOW}Downloading $package using $image..${NOCOLOUR}"
    # The digit after the dash keeps sub-packages such as -dev, -doc or -openrc out of the match
    fetch_cmd+="; apk fetch --quiet -o /tmp/apks $package; cp /tmp/apks/$package-[0-9]*.apk /output/$output_file; chmod 644 /output/$output_file"
  done
  if ! sudo docker run --rm $DNS_VOLUME --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --mount type=bind,source=$PWD,target=/output --entrypoint sh "$image" -c "$fetch_cmd"; then
    return 1
  fi
  for spec in "$@"; do
    output_file="${spec##*:}"
    if [ ! -s "$output_file" ]; then
      return 1
    fi
  done
  return 0
}

# Download Hickory DNS file
# Usage: download_hickory_dns <image> <libgcc_output_file> <hickory_dns_output_file>
download_hickory_dns() {
  local image="$1" libgcc_file="$2" hickory_file="$3"
  if ! download_apks "$image" "libgcc:$libgcc_file" "hickory-dns:$hickory_file"; then
    echo -e "${RED}There is a problem downloading libgcc and hickory-dns. Please disable DNS over HTTPS if the problem persists. Exiting..${NOCOLOUR}"
    rm -f "$libgcc_file" "$hickory_file"
    exit 1
  fi
}

# Download DNScrypt file
# Only the binary is taken out of the Alpine package, so nothing is installed and the package
# dependencies (ca-certificates) are not needed.
# Usage: download_dnscrypt <image> <output_file>
download_dnscrypt() {
  local image="$1" output_file="$2"
  echo -e "${YELLOW}Downloading dnscrypt-proxy using $image..${NOCOLOUR}"
  local fetch_cmd="set -e; apk update --quiet; mkdir -p /tmp/apks; apk fetch --quiet -o /tmp/apks dnscrypt-proxy; tar -xzf /tmp/apks/dnscrypt-proxy-[0-9]*.apk -C /tmp/apks usr/bin/dnscrypt-proxy; cp /tmp/apks/usr/bin/dnscrypt-proxy /output/$output_file; chmod 755 /output/$output_file"
  if ! sudo docker run --rm $DNS_VOLUME --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --mount type=bind,source=$PWD,target=/output --entrypoint sh "$image" -c "$fetch_cmd" || [ ! -s "$output_file" ]; then
    echo -e "${RED}There is a problem downloading dnscrypt. Please disable DNS over HTTPS if the problem persists. Exiting..${NOCOLOUR}"
    rm -f "$output_file"
    exit 1
  fi
}

# Copy a binary out of a tunnel image. Docker pulls the variant that matches the host,
# so no architecture detection is needed. Nothing is fetched from inside the container.
# Usage: download_tunnel_binary <image> <binary_name> <output_file>
download_tunnel_binary() {
  local image="$1" binary="$2" output_file="$3"
  echo -e "${YELLOW}Copying $binary from $image..${NOCOLOUR}"
  if ! sudo docker run --rm --network none --mount type=bind,source=$PWD,target=/output --entrypoint sh "$image" -c 'set -e; cp "$(command -v "$1")" "/output/$2"; chmod 755 "/output/$2"' sh "$binary" "$output_file" || [ ! -s "$output_file" ]; then
    echo -e "${RED}There is a problem copying $binary from $image. Exiting..${NOCOLOUR}"
    rm -f "$output_file"
    exit 1
  fi
}

# Download IPtables file
download_iptables() {
  if ! download_apks "ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION" "libmnl:$libmnl_apk_file" "libnftnl:$libnftnl_apk_file" "iptables:$iptables_apk_file"; then
    echo -e "${RED}There is a problem downloading libmnl, libnftnl and iptables. Please disable DNS over HTTPS if the problem persists. Exiting..${NOCOLOUR}"
    rm -f "$libmnl_apk_file" "$libnftnl_apk_file" "$iptables_apk_file"
    exit 1
  fi
}

# Wait for a process to start inside a container
wait_for_process() {
  local container="$1"
  local process="$2"
  local started=0
  local attempt
  sleep 1
  for attempt in $(seq 1 10); do
    if sudo docker exec "$container" pgrep -x "$process" > /dev/null 2>&1; then
      started=1
      break
    fi
    echo -e "${YELLOW}Attempt $attempt/10: $process not running yet...${NOCOLOUR}"
    sleep 1
  done
  if [ "$started" -eq 0 ]; then
    echo -e "${RED}$process did not start in $container within 10 seconds. Exiting..${NOCOLOUR}"
    exit 1
  fi
}

# Create IP to Proxy router
#
# One router container holds a tunN device and a bind IP for every proxy.
# Bind IPs are private by default (10.111.x.y). USE_PUBLIC_IPS=true uses each
# proxy's host IP instead. The bind IPs are written to router-data/router_ips.txt.
#   socks5 proxies use hev-socks5-tunnel, all other proxies use tun2socks.
#   The engines run in a child namespace with a macvlan NIC, so that the
#   bind IPs never capture the connections to the proxies.
# The setup runs from router.sh every time the container starts.
#
# Optional properties: DNS_MODE=dnscrypt|host|none  DEFAULT_TUN=1
#                      USE_PUBLIC_IPS=false  PRIVATE_IP_PREFIX=10.111
#                      VERIFY_ROUTER=false
# Usage: create_IP_to_Proxy_router <router_name>
create_IP_to_Proxy_router() {
  local router_name="$1"
  local router_image="alpine:latest"
  local dns_mode="${DNS_MODE:-dnscrypt}"
  local default_tun="${DEFAULT_TUN:-1}"
  local private_ip_prefix="${PRIVATE_IP_PREFIX:-10.111}"
  local engine_mounts=()
  local attempt
  # An automatic update would replace the router and cut off the containers using it
  local AUTO_UPDATE_CONTAINERS=false

  if [[ ! "$dns_mode" =~ ^(dnscrypt|host|none)$ ]]; then
    echo -e "${RED}DNS_MODE must be dnscrypt, host or none. Exiting..${NOCOLOUR}"
    exit 1
  fi
  if [[ ! "$private_ip_prefix" =~ ^(10\.[0-9]{1,3}|172\.(1[6-9]|2[0-9]|3[01])|192\.168)$ ]]; then
    echo -e "${RED}PRIVATE_IP_PREFIX must be the first two octets of a private range. Exiting..${NOCOLOUR}"
    exit 1
  fi
  if [ ! -f "$proxies_file" ]; then
    echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
    exit 1
  fi

  # Unbound traffic uses tun$DEFAULT_TUN. A tunnel that does not exist would leave it on the direct connection
  local proxy_count
  proxy_count=$(sed 's/^[[:space:]]*//;s/[[:space:]]*$//' "$proxies_file" | grep -v '^$' | grep -vc '^#')
  if [[ ! "$default_tun" =~ ^[1-9][0-9]{0,4}$ ]] || [ "$default_tun" -gt "$proxy_count" ]; then
    echo -e "${RED}DEFAULT_TUN must be a number from 1 to the number of proxies ($proxy_count), got '$default_tun'. Exiting..${NOCOLOUR}"
    exit 1
  fi

  sudo docker pull $router_image

  # Copy the tunnel engines from their images, only for the proxy types in use
  if grep -qE '^[[:space:]]*socks(5h?)?://' "$proxies_file"; then
    if [ ! -s "$hev_binary_file" ]; then
      download_tunnel_binary "ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION" hev-socks5-tunnel "$hev_binary_file"
    fi
    engine_mounts+=(--mount type=bind,source=$PWD/$hev_binary_file,target=/usr/local/bin/hev-socks5-tunnel,readonly)
  fi
  if grep -vE '^[[:space:]]*($|#|socks(5h?)?://)' "$proxies_file" | grep -q .; then
    if [ ! -s "$tun2socks_binary_file" ]; then
      download_tunnel_binary "xjasonlyu/tun2socks:$TUN2SOCKS_VERSION" tun2socks "$tun2socks_binary_file"
    fi
    engine_mounts+=(--mount type=bind,source=$PWD/$tun2socks_binary_file,target=/usr/local/bin/tun2socks,readonly)
  fi

  if [ ! -f $dnscrypt_config_file ]; then
    create_dnscrypt_config
  fi

  # Holds only the bind IPs, so it can be shared with other containers
  mkdir -p $PWD/$router_data_folder

  # The router runs this script on every start, so the tunnels survive restarts
  cat > "$router_script_file" <<'ROUTER_EOF'
set -eu

DNSCRYPT_UID=5353
PROXIES_FILE=/root/proxies.txt
T2S=/usr/local/bin/tun2socks
HEV=/usr/local/bin/hev-socks5-tunnel
DNSCRYPT=/usr/bin/dnscrypt-proxy
DNSCRYPT_CFG=/etc/dnscrypt/dnscrypt-proxy.toml

IPS_FILE=/etc/fleet/$ROUTER_IPS_FILE

say()     { echo -e "${YELLOW}[fleet] $*${NOCOLOUR}"; }
say_ok()  { echo -e "${GREEN}[fleet] $*${NOCOLOUR}"; }
say_err() { echo -e "${RED}[fleet] $*${NOCOLOUR}"; }

# Tell the host script whether the setup succeeded
rm -f /etc/fleet/ready /etc/fleet/failed
trap '[ $? -eq 0 ] || touch /etc/fleet/failed' EXIT

# Tools are installed on the first start only, so a restart does not depend on the mirror
if [ ! -f /root/.tools_installed ]; then
  sed -i "/community/s/^#//" /etc/apk/repositories
  apk add --no-cache --quiet iptables iproute2 curl util-linux bind-tools dnscrypt-proxy
  touch /root/.tools_installed
fi

# Scheme test: socks5 family goes to hev, everything else to tun2socks.
is_socks5() {
  case "$1" in
    socks5://*|socks5h://*|socks://*) return 0 ;;
  esac
  return 1
}

# Split socks5://[user:pass@]host:port into S_USER, S_PASS, S_HOST, S_PORT.
parse_socks() {
  rest=${1#*://}
  rest=${rest%%/*}
  case "$rest" in
    *@*) cred=${rest%@*}; hostport=${rest##*@} ;;
    *)   cred=""; hostport=$rest ;;
  esac
  S_HOST=${hostport%:*}
  S_PORT=${hostport##*:}
  if [ -n "$cred" ]; then
    S_USER=${cred%%:*}
    S_PASS=${cred#*:}
  else
    S_USER=""
    S_PASS=""
  fi
}

mkdir -p /etc/fleet /etc/dnscrypt
: > "$IPS_FILE"

# --- proxy list ---
sed 's/^[[:space:]]*//;s/[[:space:]]*$//' "$PROXIES_FILE" | grep -v '^$' | grep -v '^#' > /tmp/proxies.list || true
N=$(wc -l < /tmp/proxies.list | tr -d ' ')
[ "$N" -gt 0 ] || { say_err "No proxies in $PROXIES_FILE. Exiting.."; exit 1; }

# DEFAULT_TUN must name one of the N tunnels, as the proxies file can change between starts
case "$DEFAULT_TUN" in
  ''|0*|*[!0-9]*|??????*) say_err "DEFAULT_TUN must be a number from 1 to $N, got '$DEFAULT_TUN'. Exiting.."; exit 1 ;;
esac
[ "$DEFAULT_TUN" -le "$N" ] || { say_err "DEFAULT_TUN=$DEFAULT_TUN but there are only $N proxies. Exiting.."; exit 1; }

HAS_SOCKS=false
HAS_OTHER=false
while read -r p; do
  if is_socks5 "$p"; then HAS_SOCKS=true; else HAS_OTHER=true; fi
done < /tmp/proxies.list
say "Engines needed: hev-socks5-tunnel=$HAS_SOCKS tun2socks=$HAS_OTHER .."

# --- tunnel engines (mounted from the host) ---
if [ "$HAS_OTHER" = true ] && [ ! -x "$T2S" ]; then
  say_err "tun2socks is missing at $T2S. Exiting.."
  exit 1
fi
if [ "$HAS_SOCKS" = true ] && [ ! -x "$HEV" ]; then
  say_err "hev-socks5-tunnel is missing at $HEV. Exiting.."
  exit 1
fi

# --- dnscrypt user ---
if [ "$DNS_MODE" = dnscrypt ]; then
  id -u dnscrypt >/dev/null 2>&1 || adduser -D -H -u "$DNSCRYPT_UID" dnscrypt
fi

# --- clean up a previous run ---
pkill -f "$DNSCRYPT" 2>/dev/null || true
pkill -f "$T2S" 2>/dev/null || true
pkill -f "$HEV" 2>/dev/null || true
pkill -f "unshare -n sleep infinity" 2>/dev/null || true
sleep 1
for d in $(ip -o link show | awk -F': ' '{print $2}' | cut -d@ -f1 | grep '^tun[0-9]' || true); do
  ip link del "$d" 2>/dev/null || true
done
ip link del mvd0 2>/dev/null || true
for p in $(ip rule show | awk -F: '$1>=100 && $1<=30000 {print $1}' | sort -un); do
  while ip rule del pref "$p" 2>/dev/null; do :; done
done
for t in $(seq 1001 1999); do ip route flush table "$t" 2>/dev/null || true; done
while iptables -t nat -D OUTPUT -m owner --uid-owner "$DNSCRYPT_UID" -j RETURN 2>/dev/null; do :; done
while iptables -t nat -D OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53 2>/dev/null; do :; done
while iptables -t nat -D OUTPUT -p tcp --dport 53 -j DNAT --to-destination 127.0.0.1:53 2>/dev/null; do :; done
iptables -t nat -S POSTROUTING 2>/dev/null | grep -- "-s " | grep -- "! -o tun+" | while read -r rule; do eval "iptables -t nat ${rule/-A /-D }" 2>/dev/null || true; done

sysctl -qw net.ipv6.conf.all.disable_ipv6=1 2>/dev/null || true

# --- network parameters from the router's eth0 ---
ETH_CIDR=$(ip -o -4 addr show dev eth0 | awk '{print $4}')
ETH_IP=${ETH_CIDR%/*}
PFX=${ETH_CIDR#*/}
BASE=$(echo "$ETH_IP" | cut -d. -f1-3)
GW=$(ip route show default | awk '{print $3; exit}')
DIAL_IP="$BASE.250"
if [ "$USE_PUBLIC_IPS" != true ]; then
  case "$ETH_IP" in
    "$PRIVATE_IP_PREFIX".*) say_err "PRIVATE_IP_PREFIX $PRIVATE_IP_PREFIX overlaps eth0 ($ETH_CIDR). Choose another. Exiting.."; exit 1 ;;
  esac
fi
say "eth0=$ETH_CIDR gw=$GW dialer=$DIAL_IP/$PFX dns_mode=$DNS_MODE"

# --- dialer namespace ---
unshare -n sleep infinity < /dev/null &
DPID=$!
sleep 1
if ! kill -0 "$DPID" 2>/dev/null; then
  say_err "Dialer namespace failed. Exiting.."
  exit 1
fi

ip link add mvd0 link eth0 type macvlan mode bridge
ip link set mvd0 netns "$DPID"
nsenter -t "$DPID" -n sh -c "ip link set lo up; ip link set mvd0 up; ip addr add $DIAL_IP/$PFX dev mvd0; ip route add default via $GW dev mvd0"

DIRECT_IP=$(nsenter -t "$DPID" -n curl -fs --max-time 10 https://ifconfig.me || true)
if [ -z "$DIRECT_IP" ]; then
  say_err "Dialer namespace cannot reach the internet via macvlan. Exiting.."
  nsenter -t "$DPID" -n ip addr || true
  nsenter -t "$DPID" -n ip route || true
  exit 1
fi
say_ok "Dialer connectivity OK."

sysctl -qw net.ipv4.ip_nonlocal_bind=1 2>/dev/null || true

# --- one tunnel per proxy ---
ENGINE_LOG_LEVEL=warn
if [ "$ENABLE_LOGS" = true ]; then ENGINE_LOG_LEVEL=debug; fi
i=0
while read -r proxy; do
  i=$((i+1))
  dev="tun$i"
  if [ "$USE_PUBLIC_IPS" = true ]; then
    hostport=${proxy##*@}
    hostport=${hostport#*://}
    bind_ip=${hostport%%:*}
    if ! echo "$bind_ip" | grep -qE '^([0-9]{1,3}\.){3}[0-9]{1,3}$' || grep -qxF "$bind_ip" "$IPS_FILE"; then
      say_err "USE_PUBLIC_IPS=true needs a unique IPv4 host per proxy (proxy $i: $bind_ip). Exiting.."
      exit 1
    fi
  else
    bind_ip="$PRIVATE_IP_PREFIX.$(( (i - 1) / 254 )).$(( (i - 1) % 254 + 1 ))"
  fi
  table=$((1000 + i))

  if is_socks5 "$proxy"; then
    engine=hev-socks5-tunnel
    parse_socks "$proxy"
    # hev-socks5-tunnel only reads a config file path, so the config is piped
    # through stdin (/dev/fd/0) instead of writing a yml file for every proxy.
    say "Starting $dev  engine=$engine  bind=$bind_ip  proxy=${proxy##*@} .."
    {
      echo "misc:"
      echo "  log-level: $ENGINE_LOG_LEVEL"
      echo "tunnel:"
      echo "  name: $dev"
      echo "  multi-queue: false"
      echo "  icmp: 'reply'"
      echo "socks5:"
      echo "  address: '$S_HOST'"
      echo "  port: $S_PORT"
      echo "  udp: 'udp'"
      if [ -n "$S_USER" ]; then
        echo "  username: '$S_USER'"
        echo "  password: '$S_PASS'"
      fi
    } | setsid nsenter -t "$DPID" -n "$HEV" /dev/fd/0 &
  else
    engine=tun2socks
    say "Starting $dev  engine=$engine  bind=$bind_ip  proxy=${proxy##*@} .."
    setsid nsenter -t "$DPID" -n "$T2S" --device "$dev" --proxy "$proxy" --loglevel "$ENGINE_LOG_LEVEL" < /dev/null &
  fi

  up=false
  for _ in $(seq 1 40); do
    if nsenter -t "$DPID" -n ip link show "$dev" >/dev/null 2>&1; then up=true; break; fi
    sleep 0.25
  done
  if [ "$up" != true ]; then
    say_err "$dev did not appear ($engine). Exiting.."
    exit 1
  fi

  nsenter -t "$DPID" -n ip link set "$dev" netns 1

  ip link set "$dev" up
  ip addr replace "$bind_ip/32" dev "$dev"
  ip route replace default dev "$dev" table "$table"
  ip rule add pref $((200 + i)) from "$bind_ip" lookup "$table"

  iptables -t nat -C POSTROUTING -s "$bind_ip" ! -o tun+ -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -s "$bind_ip" ! -o tun+ -j MASQUERADE

  echo "$bind_ip" >> "$IPS_FILE"
done < /tmp/proxies.list

# --- default exit: unbound traffic goes through tun$DEFAULT_TUN ---
DEFAULT_TABLE=$((1000 + DEFAULT_TUN))
ip rule add pref 30000 lookup "$DEFAULT_TABLE"
say "Unbound traffic -> tun$DEFAULT_TUN (table $DEFAULT_TABLE)"

# --- DNS mode ---
case "$DNS_MODE" in
  none)
    say "DNS: no bypass (follows tun$DEFAULT_TUN)"
    ;;

  host)
    ip rule add pref 100 ipproto udp dport 53 lookup main
    ip rule add pref 100 ipproto tcp dport 53 lookup main
    say "DNS: host resolver via eth0"
    ;;

  dnscrypt)

    # Port 53 is privileged. Dropping to uid 5353 also drops the capability
    # to bind it, so pass net_bind_service explicitly.
    setsid setpriv --reuid="$DNSCRYPT_UID" --regid="$DNSCRYPT_UID" --clear-groups --inh-caps=+net_bind_service --ambient-caps=+net_bind_service "$DNSCRYPT" -config "$DNSCRYPT_CFG" < /dev/null &
    sleep 3
    if ! pgrep -f "$DNSCRYPT" >/dev/null 2>&1; then
      say_err "dnscrypt-proxy exited. Exiting.."
      exit 1
    fi

    # dnscrypt's own upstream queries are exempt by uid, so they reach tun$DEFAULT_TUN
    iptables -t nat -A OUTPUT -m owner --uid-owner "$DNSCRYPT_UID" -j RETURN
    iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53
    iptables -t nat -A OUTPUT -p tcp --dport 53 -j DNAT --to-destination 127.0.0.1:53
    say "DNS: dnscrypt-proxy (uid $DNSCRYPT_UID) via tun$DEFAULT_TUN"
    ;;
esac

# The tunnels are ready for use. The checks below are only reported in the logs.
touch /etc/fleet/ready

# --- verify (off by default, VERIFY_ROUTER=true turns it on) ---
# Checks DNS and the default exit only. Proxies are not called one by one.
if [ "$VERIFY_ROUTER" = true ]; then
  say "Verifying .."
  if dig +time=5 +tries=1 ifconfig.me +short | grep -q .; then
    echo -e "  ${GREEN}DNS OK${NOCOLOUR}"
  else
    echo -e "  ${RED}DNS FAILED (mode=$DNS_MODE)${NOCOLOUR}"
  fi
  got=$(curl -s --max-time 20 https://ifconfig.me 2>/dev/null || true)
  if [ -n "$got" ]; then
    echo -e "  ${GREEN}unbound -> $got (expect tun$DEFAULT_TUN exit)${NOCOLOUR}"
  else
    echo -e "  ${RED}unbound request FAILED${NOCOLOUR}"
  fi
fi
say_ok "Ready: $N tunnel(s). Bind addresses in $IPS_FILE"

# Keep the container, and with it the network, running
trap - EXIT
exec sleep infinity
ROUTER_EOF

  # The router always keeps its logs, so that they can be read with docker logs
  local router_logs="--log-driver=json-file --log-opt max-size=1m"

  # No memory or CPU limits, as this one container carries the traffic of all proxies
  docker_parameters=($router_logs $DNS_VOLUME --cap-add=NET_ADMIN --cap-add=SYS_ADMIN --device /dev/net/tun --sysctl net.ipv4.conf.all.rp_filter=0 --sysctl net.ipv4.conf.default.rp_filter=0 -e DNS_MODE="$dns_mode" -e DEFAULT_TUN="$default_tun" -e PRIVATE_IP_PREFIX="$private_ip_prefix" -e USE_PUBLIC_IPS="$USE_PUBLIC_IPS" -e ENABLE_LOGS="$ENABLE_LOGS" -e VERIFY_ROUTER="$VERIFY_ROUTER" -e ROUTER_IPS_FILE="$router_ips_file" -e RED="$RED" -e GREEN="$GREEN" -e YELLOW="$YELLOW" -e NOCOLOUR="$NOCOLOUR" --mount type=bind,source=$PWD/$router_script_file,target=/root/router.sh,readonly --mount type=bind,source=$PWD/$proxies_file,target=/root/proxies.txt,readonly --mount type=bind,source=$PWD/$dnscrypt_config_file,target=/etc/dnscrypt/dnscrypt-proxy.toml,readonly --mount type=bind,source=$PWD/$router_data_folder,target=/etc/fleet "${engine_mounts[@]}" $router_image sh /root/router.sh)
  execute_docker_command "Router" "$router_name" "$router_image" "${docker_parameters[@]}"

  echo -e "${YELLOW}Waiting for the router to set up the tunnels..${NOCOLOUR}"
  for attempt in $(seq 1 600); do
    if [ -f "$PWD/$router_data_folder/ready" ] || [ -f "$PWD/$router_data_folder/failed" ]; then
      break
    fi
    sleep 1
  done
  if [ ! -f "$PWD/$router_data_folder/ready" ] || [ ! -s "$PWD/$router_data_folder/$router_ips_file" ]; then
    echo -e "${RED}Router setup failed. Check docker logs $router_name for the reason. Exiting..${NOCOLOUR}"
    exit 1
  fi
  echo -e "${GREEN}Bind IPs are saved in $router_data_folder/$router_ips_file${NOCOLOUR}"
}

# Execute docker command
# Usage: execute_docker_command <app_name> <container_name> <image> "${docker_parameters[@]}"
# The image is used for the Watchtower label and to find existing direct-connection containers of the same image.
execute_docker_command() {
  # Store parameters as an array
  local container_parameters=("$@")
  local app_name=${container_parameters[0]}
  local container_name=${container_parameters[1]}
  local container_image=${container_parameters[2]}
  local CONTAINER_ID
  local DOCKER_INIT
  local WATCH_TOWER_LABEL
  if [[ "$USE_DOCKER_INIT" = true ]]; then
    DOCKER_INIT="--init"
  fi

  # Enable Watchtower auto-update for containers using the ':latest' tag (and the architecture
  # specific arm64v8 / arm32v7 tags), but skip Watchtower itself to avoid recursive self-updating.
  if [[ "$AUTO_UPDATE_CONTAINERS" == true && ( "$container_image" == *":latest"* || "$container_image" == *":arm64v8"* || "$container_image" == *":arm32v7"* ) ]]; then
    WATCH_TOWER_LABEL="--label=com.centurylinklabs.watchtower.scope=$UNIQUE_ID"
  fi

  echo -e "${YELLOW}Starting $app_name container..${NOCOLOUR}"

  # Check if container exists
  # Tunnel/VPN, restart helpers and Watchtower images get the name check only
  local check_image="$container_image"
  local skip_pattern
  for skip_pattern in "${skip_check_images[@]}"; do
    if [[ "$container_image" == $skip_pattern ]]; then
      check_image=""
      break
    fi
  done
  # True if the docker run parameters contain any --network flag.
  # Only containers started without --network use Docker's default bridge.
  local has_network_flag=false
  local param
  for param in "${container_parameters[@]:3}"; do
    if [[ "$param" == --network* ]]; then
      has_network_flag=true
      break
    fi
  done
  check_container_exists "$container_name" "$check_image" "$has_network_flag"
  if [[ "$app_name" == "VPN" ]]; then
    CONTAINER_ID=$(eval "sudo docker run $DOCKER_INIT -d --name $container_name --restart=always ${container_parameters[@]:3}")
  else
    CONTAINER_ID=$(sudo docker run $DOCKER_INIT -d $WATCH_TOWER_LABEL --name $container_name --restart=always "${container_parameters[@]:3}")
  fi

  if [[ "$container_image" == *"hev-socks5-tunnel"* ]]; then
    wait_for_process "$container_name" "hev-socks5-tunnel"
  fi

  if [[ "$container_image" == *"tun2socks"* ]]; then
    wait_for_process "$container_name" "tun2socks"
  fi

  # Check if the container started successfully
  if [[ -n "$CONTAINER_ID" ]]; then
    echo -e "${GREEN}Container $container_name started successfully.${NOCOLOUR}"
  else
    echo -e "${RED}Failed to start container for $app_name..Exiting..${NOCOLOUR}"
    exit 1
  fi

  # Delay between each container start
  if [[ $DELAY_BETWEEN_CONTAINER =~ ^[0-9]+$ ]]; then
    sleep $DELAY_BETWEEN_CONTAINER
  fi
}

# Check if hostname should be enabled
is_hostname_enabled() {
  [[ $WIPTER_EMAIL && $WIPTER_PASSWORD ]] && return 0
  [[ $IDLEPAY_KEY ]] && return 0
  [[ $NETYIELD_API_KEY ]] && return 0
  return 1
}

# Check if proxy mode is enabled
is_proxy_mode_enabled() {
  [[ $IDLEPAY_KEY && "$IDLEPAY_PROXY_MODE" = true ]] && return 0
  [[ $PROXYBASEXYZ_MNEMONIC && "$PROXYBASEXYZ_PROXY_MODE" = true ]] && return 0
  [[ $UR_AUTH_TOKEN && "$UR_NETWORK_PROXY_MODE" = true ]] && return 0
  [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" = true ]] && return 0
  [[ $TRAFFMONETIZER_TOKEN && "$TRAFFMONETIZER_ROUTER_MODE" = true ]] && return 0
  return 1
}

# Check if tun container is required
is_tun_required() {
  [[ "$MYSTERIUM" = true ]] && return 0
  [[ "$UPROCK" = true ]] && return 0
  [[ "$CUSTOM_FIREFOX" = true ]] && return 0
  [[ "$CUSTOM_CHROME" = true ]] && return 0
  [[ $EBESUCHER_USERNAME ]] && return 0
  [[ $ADNADE_USERNAME ]] && return 0
  [[ $BITPING_EMAIL && $BITPING_PASSWORD ]] && return 0
  [[ $REPOCKET_API ]] && return 0
  [[ $TRAFFMONETIZER_TOKEN && "$TRAFFMONETIZER_ROUTER_MODE" != true ]] && return 0
  [[ $UR_AUTH_TOKEN && "$UR_NETWORK_PROXY_MODE" != true ]] && return 0
  [[ $IDLEPAY_KEY && "$IDLEPAY_PROXY_MODE" != true ]] && return 0
  [[ $PROXYBASEXYZ_MNEMONIC && "$PROXYBASEXYZ_PROXY_MODE" != true ]] && return 0
  [[ $GRASS_EMAIL && $GRASS_PASSWORD ]] && return 0
  [[ $GRADIENT_EMAIL && $GRADIENT_PASSWORD ]] && return 0
  [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" != true ]] && return 0
  [[ $NETYIELD_API_KEY ]] && return 0
  [[ $PROXYRACK_API ]] && return 0
  [[ $PROXYBASE_ACCOUNT_ID ]] && return 0
  [[ $IPROYALS_EMAIL && $IPROYALS_PASSWORD ]] && return 0
  [[ $WIPTER_EMAIL && $WIPTER_PASSWORD ]] && return 0
  [[ $HONEYGAIN_EMAIL && $HONEYGAIN_PASSWORD ]] && return 0
  [[ $TITAN_HASH ]] && return 0
  [[ $ANTGAIN_API_KEY ]] && return 0
  [[ $PEER2PROFIT_EMAIL ]] && return 0
  [[ $NP_COOKIE ]] && return 0
  [[ $PACKETSTREAM_CID ]] && return 0
  [[ $PROXYLITE_USER_ID ]] && return 0
  [[ "$EARNAPP" = true ]] && return 0
  return 1
}

# Start all containers
start_containers() {

  local i=$1
  local proxy=$2
  local vpn_enabled=$3
  local NETWORK_TUN
  local localhost_address="127.0.0.1"
  local local_IP_address
  local DNS_VOLUME="--mount type=bind,source=$PWD/$dns_resolver_file,target=/etc/resolv.conf,readonly"
  local TUN_DNS_VOLUME

  if [[ "$USE_DOCKER_EMBEDDED_DNS" = true ]]; then
    DNS_VOLUME="";
  fi

   if [[ "$container_pulled" = false && "$START_ONLY" != true ]]; then

    # For users with Docker-in-Docker, the PWD path is on the host where Docker is installed.
    # The files are created in the same path as the inner Docker path.
    printf 'nameserver 8.8.8.8\nnameserver 8.8.4.4\nnameserver 1.1.1.1\nnameserver 1.0.0.1\n' > $dns_resolver_file;
    if [ ! -f $dns_resolver_file ]; then
      echo -e "${RED}There is a problem creating resolver file. Exiting..${NOCOLOUR}";
      exit 1;
    fi
    sudo docker pull docker:cli
    if sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c "if [ ! -f /output/$dns_resolver_file ]; then exit 0; else exit 1; fi"; then
      docker_in_docker_detected=true
    fi
    sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c "if [ ! -f /output/$dns_resolver_file ]; then printf 'nameserver 8.8.8.8\nnameserver 8.8.4.4\nnameserver 1.1.1.1\nnameserver 1.0.0.1\n' > /output/$dns_resolver_file; printf 'Docker-in-Docker is detected. The script runs with limited features.\nThe files and folders are created in the same path on the host where your parent docker is installed.\n'; fi"
  fi

  if [[ "$ENABLE_LOGS" != true ]]; then
    LOGS_PARAM="--log-driver none"
    TUN_LOG_PARAM="silent"
  else
    LOGS_PARAM="--log-driver=json-file --log-opt max-size=100k"
    TUN_LOG_PARAM="debug"
  fi

  if [[ $MAX_MEMORY ]]; then
    MAX_MEMORY_PARAM="-m $MAX_MEMORY"
  fi

  if [[ $MEMORY_RESERVATION ]]; then
    MEMORY_RESERVATION_PARAM="--memory-reservation=$MEMORY_RESERVATION"
  fi

  if [[ $MEMORY_SWAP ]]; then
    MEMORY_SWAP_PARAM="--memory-swap=$MEMORY_SWAP"
  fi

  if [[ $CPU ]]; then
    CPU_PARAM="--cpus=$CPU"
  fi

  if [[ $i && $proxy && "$START_ONLY" != true ]]; then
    NETWORK_TUN="--network=container:tun$UNIQUE_ID$i"

    if [ "$MYSTERIUM" = true ] && [ "$CLOSE_ALL_PORTS" != true ]; then
      mysterium_first_port=$(check_open_ports $mysterium_first_port)
      if ! expr "$mysterium_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $mysterium_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Mysterium node. Resolve or disable Mysterium to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      mysterium_port="-p $mysterium_first_port:4449 "
    fi

    if [[ $EBESUCHER_USERNAME ]] && [ "$CLOSE_ALL_PORTS" != true ]; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port)
      if ! expr "$ebesucher_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $ebesucher_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Ebesucher. Resolve or disable Ebesucher to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      if [ "$EBESUCHER_USE_CHROME" = true ]; then
          ebesucher_port="-p $ebesucher_first_port:3000 "
      else
          ebesucher_port="-p $ebesucher_first_port:5800 "
      fi
    fi

    if [[ $ADNADE_USERNAME ]] && [ "$CLOSE_ALL_PORTS" != true ]; then
      adnade_first_port=$(check_open_ports $adnade_first_port)
      if ! expr "$adnade_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $adnade_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Adnade. Resolve or disable Adnade to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      if [ "$ADNADE_USE_CHROME" = true ]; then
          adnade_port="-p $adnade_first_port:3500 "
      else
          adnade_port="-p $adnade_first_port:5900 "
      fi
    fi

    if [ "$UPROCK" = true ] && [ "$CLOSE_ALL_PORTS" != true ]; then
      uprock_first_port=$(check_open_ports $uprock_first_port)
      if ! expr "$uprock_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $uprock_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Uprock. Resolve or disable Uprock to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      uprock_port="-p $uprock_first_port:5111 "
    fi

    if [ "$CUSTOM_FIREFOX" = true ] && [ "$CLOSE_ALL_PORTS" != true ]; then
      custom_firefox_first_port=$(check_open_ports $custom_firefox_first_port)
      if ! expr "$custom_firefox_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $custom_firefox_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Custom Firefox. Resolve or disable Custom Firefox to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      custom_firefox_port="-p $custom_firefox_first_port:5911 "
    fi

    if [ "$CUSTOM_CHROME" = true ] && [ "$CLOSE_ALL_PORTS" != true ]; then
      custom_chrome_first_port=$(check_open_ports $custom_chrome_first_port)
      if ! expr "$custom_chrome_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $custom_chrome_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Custom Chrome. Resolve or disable Custom Chrome to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      custom_chrome_port="-p $custom_chrome_first_port:3200 "
    fi

    if is_hostname_enabled; then
      HOST_NAME="--hostname $DEVICE_NAME$i"
    fi

    combined_ports=$mysterium_port$ebesucher_port$adnade_port$custom_firefox_port$custom_chrome_port$uprock_port

    if [ "$vpn_enabled" = true ];then
      # Starting vpn containers
      if [ "$container_pulled" = false ]; then
        sudo docker pull qmcgaw/gluetun:$GLUETUN_VERSION
      fi
      if  [ "$USE_DNS_OVER_HTTPS" = true ]; then
         dns_option="-e DOT=on"
      else
         dns_option="-e DOT=off"
      fi
      NETWORK_TUN="--network=container:gluetun$UNIQUE_ID$i"
      docker_parameters=($HOST_NAME $LOGS_PARAM $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM  $proxy -e BLOCK_MALICIOUS=off $dns_option --device /dev/net/tun --cap-add=NET_ADMIN $combined_ports --no-healthcheck qmcgaw/gluetun:$GLUETUN_VERSION)
      execute_docker_command "VPN" "gluetun$UNIQUE_ID$i" "qmcgaw/gluetun:$GLUETUN_VERSION" "${docker_parameters[@]}"
    elif [ "$vpn_enabled" = false ];then
      NETWORK_TUN="--network=multi$UNIQUE_ID$i"
      new_subnet=$(find_next_available_subnet)
      check_network_exists multi$UNIQUE_ID$i
      if NETWORK_ID=$(sudo docker network create multi$UNIQUE_ID$i --driver bridge --subnet $new_subnet); then
        echo -e "${GREEN}Network multi$UNIQUE_ID$i created successfully.${NOCOLOUR}"
        if sudo iptables -t nat -I POSTROUTING -s $new_subnet -j SNAT --to-source $proxy; then
          echo "$new_subnet" "$proxy" | tee -a $subnets_file
        else
          echo -e "${RED}The iptables command failed..Exiting..${NOCOLOUR}"
          exit 1
        fi
      else
        echo -e "${RED}Failed to create network multi$UNIQUE_ID$i..Exiting..${NOCOLOUR}"
        exit 1
      fi
    elif [ "$USE_TUN2PROXY" = true ];then
      # Starting tun2proxy containers
      if [ "$container_pulled" = false ]; then
        sudo docker pull ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION
      fi
      if [[ "$ENABLE_LOGS" != true ]]; then
        TUN_LOG_PARAM="off"
      else
        TUN_LOG_PARAM="trace"
      fi
      if [ "$USE_SOCKS5_DNS" = true ]; then
         dns_option="--dns direct"
      elif  [ "$USE_DNS_OVER_HTTPS" = true ]; then
         dns_option="--dns over-tcp"
      else
         dns_option="--dns virtual"
      fi
      if [ "$USE_CUSTOM_NETWORK" = true ] && { [ -z "$CUSTOM_NETWORK" ] || [ "$i" -eq 1 ] || [ "$((i % 1000))" -eq 0 ]; }; then
        echo -e "${GREEN}Creating new network..${NOCOLOUR}"
        network_name="net$UNIQUE_ID$i"
        CUSTOM_NETWORK="--network=$network_name"
        check_network_exists $network_name
        if NETWORK_ID=$(sudo docker network create $network_name); then
          echo -e "${GREEN}Network $network_name created successfully.${NOCOLOUR}"
        else
          echo -e "${RED}Failed to create network $network_name..Exiting..${NOCOLOUR}"
          exit 1
        fi
      fi
      docker_parameters=($HOST_NAME $LOGS_PARAM $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --device /dev/net/tun --cap-add=NET_ADMIN $combined_ports -d ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION $dns_option --proxy $proxy --verbosity $TUN_LOG_PARAM)
      execute_docker_command "Proxy" "tun$UNIQUE_ID$i" "ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION" "${docker_parameters[@]}"
    else
      # Starting tun2socks containers
      if [ "$container_pulled" = false ]; then
        if [ "$USE_SOCKS5_DNS" = true ]; then
          sudo docker pull ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION
        elif [[ "$USE_SOCKS5_DNS" != "true" && "$USE_DNS_OVER_HTTPS" != "true" && "$proxy" =~ ^(http|https|socks4|socks5):// ]]; then
          sudo docker pull ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION
        elif [[ "$USE_DNS_OVER_HTTPS" == "true" && "$proxy" == socks5://* ]]; then
          sudo docker pull ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION
        else
          sudo docker pull xjasonlyu/tun2socks:$TUN2SOCKS_VERSION
        fi
      fi
      if [ "$USE_SOCKS5_DNS" = true ]; then
        TUN_DNS_VOLUME="$DNS_VOLUME"
      elif [ "$USE_DNS_OVER_HTTPS" = true ]; then
        # socks5 proxies use hev-socks5-tunnel, all others use tun2socks. Each image gets its own files.
        local apk_image libgcc_apk hickory_dns_apk dnscrypt_binary
        if [[ "$proxy" == socks5://* ]]; then
          apk_image="ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION"
          libgcc_apk="$hev_libgcc_apk_file"
          hickory_dns_apk="$hev_hickory_dns_apk_file"
          dnscrypt_binary="$hev_dnscrypt_file"
        else
          apk_image="xjasonlyu/tun2socks:$TUN2SOCKS_VERSION"
          libgcc_apk="$tun2socks_libgcc_apk_file"
          hickory_dns_apk="$tun2socks_hickory_dns_apk_file"
          dnscrypt_binary="$tun2socks_dnscrypt_file"
        fi
        if [ "$USE_DNSCRYPT" != false ]; then
          if [ ! -s $dnscrypt_binary ]; then
            download_dnscrypt "$apk_image" "$dnscrypt_binary"
          fi
          if [ "$USE_SEPARATE_DNS" = true ]; then
            # Two instances: Google (127.0.0.1:55) and Cloudflare (127.0.0.1:56)
            if [ ! -f $dnscrypt_google_config_file ] || [ ! -f $dnscrypt_cloudflare_config_file ]; then
              create_dnscrypt_separate_config
            fi
          elif [ ! -f $dnscrypt_config_file ]; then
            create_dnscrypt_config
          fi
        else
          if [[ ! -s $hickory_dns_apk || ! -s $libgcc_apk ]]; then
            download_hickory_dns "$apk_image" "$libgcc_apk" "$hickory_dns_apk"
          fi
          if [ "$USE_SEPARATE_DNS" = true ]; then
            if [ ! -f $hickory_dns_google_config_file ] || [ ! -f $hickory_dns_cloudflare_config_file ]; then
              create_hickory_dns_separate_config
            fi
          elif [ ! -f $hickory_dns_config_file ]; then
            create_hickory_dns_config
          fi
        fi
        if [[ ! -f $iptables_apk_file && "$proxy" == socks5://* ]]; then
          download_iptables
        fi
        TUN_DNS_VOLUME="$DNS_VOLUME"
        if [ "$USE_DNSCRYPT" != false ]; then
          if [ "$USE_SEPARATE_DNS" = true ]; then
            # Redirect only the listed destination IPs; every other DNS destination is left untouched
            DNSCRYPT_RULES="iptables -t nat -A OUTPUT -p udp -d 8.8.8.8,8.8.4.4 --dport 53 -j DNAT --to-destination 127.0.0.1:55 && iptables -t nat -A OUTPUT -p udp -d 1.1.1.1,1.0.0.1 --dport 53 -j DNAT --to-destination 127.0.0.1:56"
            DNSCRYPT_START="chmod +x /proxy-dns/dnscrypt-proxy && (/proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config-google.toml &) && (/proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config-cloudflare.toml &)"
            doh_volume="--mount type=bind,source=$PWD/$dnscrypt_binary,target=/proxy-dns/dnscrypt-proxy --mount type=bind,source=$PWD/$dnscrypt_google_config_file,target=/proxy-dns/dns-config-google.toml --mount type=bind,source=$PWD/$dnscrypt_cloudflare_config_file,target=/proxy-dns/dns-config-cloudflare.toml"
            # tun2socks entrypoint runs these as ';' separated commands
            EXTRA_COMMANDS="${DNSCRYPT_RULES//&&/;};${DNSCRYPT_START//&&/;}"
          else
            DNSCRYPT_RULES='iptables -t nat -A PREROUTING -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53'
            DNSCRYPT_START='chmod +x /proxy-dns/dnscrypt-proxy && (/proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config.toml &)'
            doh_volume="--mount type=bind,source=$PWD/$dnscrypt_binary,target=/proxy-dns/dnscrypt-proxy --mount type=bind,source=$PWD/dns-config.toml,target=/proxy-dns/dns-config.toml"
            EXTRA_COMMANDS='iptables -t nat -A PREROUTING -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53;iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53;chmod +x /proxy-dns/dnscrypt-proxy; /proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config.toml &'
          fi
        else
          # libgcc may already exist in the image, so its install is allowed to fail; hickory-dns itself must install
          HICKORY_INSTALL='(apk add --allow-untrusted --no-network /iptables/libgcc.apk >/dev/null 2>&1 || true) && apk add --allow-untrusted --no-network /iptables/hickory-dns.apk'
          hickory_apk_mounts="--mount type=bind,source=$PWD/$libgcc_apk,target=/iptables/libgcc.apk --mount type=bind,source=$PWD/$hickory_dns_apk,target=/iptables/hickory-dns.apk"
          if [ "$USE_SEPARATE_DNS" = true ]; then
            # Redirect only the listed destination IPs; every other DNS destination is left untouched
            HICKORY_RULES="iptables -t nat -A OUTPUT -p udp -d 8.8.8.8,8.8.4.4 --dport 53 -j DNAT --to-destination 127.0.0.1:55 && iptables -t nat -A OUTPUT -p udp -d 1.1.1.1,1.0.0.1 --dport 53 -j DNAT --to-destination 127.0.0.1:56"
            HICKORY_START="(RUST_LOG=off hickory-dns --config /proxy-dns/hickory-dns-config-google.toml &) && (RUST_LOG=off hickory-dns --config /proxy-dns/hickory-dns-config-cloudflare.toml &)"
            doh_volume="--mount type=bind,source=$PWD/$hickory_dns_google_config_file,target=/proxy-dns/hickory-dns-config-google.toml --mount type=bind,source=$PWD/$hickory_dns_cloudflare_config_file,target=/proxy-dns/hickory-dns-config-cloudflare.toml $hickory_apk_mounts"
          else
            HICKORY_RULES='iptables -t nat -A PREROUTING -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53'
            HICKORY_START='(RUST_LOG=off hickory-dns --config /proxy-dns/hickory-dns-config.toml &)'
            doh_volume="--mount type=bind,source=$PWD/$hickory_dns_config_file,target=/proxy-dns/hickory-dns-config.toml $hickory_apk_mounts"
          fi
          # tun2socks entrypoint runs these as ';' separated commands (hev installs the apks in its own loop, so it does not use HICKORY_INSTALL)
          EXTRA_COMMANDS="${HICKORY_RULES//&&/;};${HICKORY_INSTALL//&&/;};${HICKORY_START//&&/;}"
        fi
      else
        TUN_DNS_VOLUME="$DNS_VOLUME"
      fi
      if [ "$USE_CUSTOM_NETWORK" = true ] && { [ -z "$CUSTOM_NETWORK" ] || [ "$i" -eq 1 ] || [ "$((i % 1000))" -eq 0 ]; }; then
        echo -e "${GREEN}Creating new network..${NOCOLOUR}"
        network_name="net$UNIQUE_ID$i"
        CUSTOM_NETWORK="--network=$network_name"
        check_network_exists $network_name
        if NETWORK_ID=$(sudo docker network create $network_name); then
          echo -e "${GREEN}Network $network_name created successfully.${NOCOLOUR}"
        else
          echo -e "${RED}Failed to create network $network_name..Exiting..${NOCOLOUR}"
          exit 1
        fi
      fi
      if [[ "$USE_SOCKS5_DNS" == "true" && "$proxy" == socks5://* ]]; then
        SOCKS_PROXY=$proxy
        # Strip scheme
        SOCKS_NO_SCHEME="${SOCKS_PROXY#socks5://}"
        # If auth exists, split it
        if [[ "$SOCKS_NO_SCHEME" == *@* ]]; then
          SOCKS_CREDS="${SOCKS_NO_SCHEME%@*}"
          SOCKS_HOSTPORT="${SOCKS_NO_SCHEME#*@}"
          SOCKS_USER="${SOCKS_CREDS%%:*}"
          SOCKS_PASS="${SOCKS_CREDS#*:}"
        else
          SOCKS_HOSTPORT="$SOCKS_NO_SCHEME"
          SOCKS_USER=""
          SOCKS_PASS=""
        fi
        SOCKS_ADDR="${SOCKS_HOSTPORT%%:*}"
        SOCKS_PORT="${SOCKS_HOSTPORT##*:}"
        if [[ "$ENABLE_LOGS" != true ]]; then
          TUN_LOG_PARAM="warn"
        fi
        docker_parameters=($HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK -e LOG_LEVEL=$TUN_LOG_PARAM --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --cap-add=NET_ADMIN $combined_ports -e SOCKS5_ADDR="$SOCKS_ADDR" -e SOCKS5_PORT="$SOCKS_PORT" -e SOCKS5_USERNAME="$SOCKS_USER" -e SOCKS5_PASSWORD="$SOCKS_PASS" -e ICMP='reply' --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --no-healthcheck ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION)
        execute_docker_command "Proxy" "tun$UNIQUE_ID$i" "ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION" "${docker_parameters[@]}"
      elif [[ "$USE_SOCKS5_DNS" != "true" && "$USE_DNS_OVER_HTTPS" != "true" && "$proxy" =~ ^(http|https|socks4|socks5):// ]]; then
        if [[ "$ENABLE_LOGS" != true ]]; then
          TUN_LOG_PARAM="off"
        else
          TUN_LOG_PARAM="trace"
        fi
        dns_option="--dns virtual"
        docker_parameters=($HOST_NAME $LOGS_PARAM $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --device /dev/net/tun --cap-add=NET_ADMIN $combined_ports -d ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION $dns_option --proxy $proxy --verbosity $TUN_LOG_PARAM)
        execute_docker_command "Proxy" "tun$UNIQUE_ID$i" "ghcr.io/tun2proxy/tun2proxy:$TUN2PROXY_VERSION" "${docker_parameters[@]}"
      elif [[ "$USE_DNS_OVER_HTTPS" == "true" && "$proxy" == socks5://* ]]; then
        SOCKS_PROXY=$proxy
        # Strip scheme
        SOCKS_NO_SCHEME="${SOCKS_PROXY#socks5://}"
        # If auth exists, split it
        if [[ "$SOCKS_NO_SCHEME" == *@* ]]; then
          SOCKS_CREDS="${SOCKS_NO_SCHEME%@*}"
          SOCKS_HOSTPORT="${SOCKS_NO_SCHEME#*@}"
          SOCKS_USER="${SOCKS_CREDS%%:*}"
          SOCKS_PASS="${SOCKS_CREDS#*:}"
        else
          SOCKS_HOSTPORT="$SOCKS_NO_SCHEME"
          SOCKS_USER=""
          SOCKS_PASS=""
        fi
        SOCKS_ADDR="${SOCKS_HOSTPORT%%:*}"
        SOCKS_PORT="${SOCKS_HOSTPORT##*:}"
        if [[ "$ENABLE_LOGS" != true ]]; then
          TUN_LOG_PARAM="warn"
        fi
        if [ "$USE_DNSCRYPT" != false ]; then
          # doh_volume, DNSCRYPT_RULES and DNSCRYPT_START are prepared above (single or separate DNS instances)
          # Read once, on the first socks5 proxy. container_pulled can already be true here (direct connection or VPNs start first)
          if [ -z "$HEV_ENTRYPOINT" ]; then
            sudo docker pull ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION
            HEV_ENTRYPOINT=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}} {{join .Config.Cmd " "}}' ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION)
          fi
          HEV_CMD='need_install=0; for p in libmnl libnftnl iptables; do apk info -e "$p" >/dev/null 2>&1 || need_install=1; done; if [ "$need_install" = 1 ]; then saved_route="$(ip route show default)"; ip link set eth0 down; for p in libmnl libnftnl iptables; do apk info -e "$p" >/dev/null 2>&1 || apk add --allow-untrusted --no-network "/iptables/$p.apk" || exit 1; done; ip link set eth0 up; ip route replace $saved_route; fi && '"$DNSCRYPT_RULES"' && '"$DNSCRYPT_START"' && exec '"$HEV_ENTRYPOINT"
          docker_parameters=($HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK -e LOG_LEVEL=$TUN_LOG_PARAM --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --mount type=bind,source=$PWD/iptables.apk,target=/iptables/iptables.apk --mount type=bind,source=$PWD/libmnl.apk,target=/iptables/libmnl.apk --mount type=bind,source=$PWD/libnftnl.apk,target=/iptables/libnftnl.apk $doh_volume --cap-add=NET_ADMIN $combined_ports -e SOCKS5_ADDR="$SOCKS_ADDR" -e SOCKS5_PORT="$SOCKS_PORT" -e SOCKS5_USERNAME="$SOCKS_USER" -e SOCKS5_PASSWORD="$SOCKS_PASS" -e ICMP='reply' --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --no-healthcheck --entrypoint sh ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION -c "$HEV_CMD")
        else
          # doh_volume, HICKORY_RULES and HICKORY_START are prepared above (single or separate DNS instances)
          # Read once, on the first socks5 proxy. container_pulled can already be true here (direct connection or VPNs start first)
          if [ -z "$HEV_ENTRYPOINT" ]; then
            sudo docker pull ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION
            HEV_ENTRYPOINT=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}} {{join .Config.Cmd " "}}' ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION)
          fi
          HEV_CMD='need_install=0; for p in libmnl libnftnl iptables libgcc hickory-dns; do apk info -e "$p" >/dev/null 2>&1 || need_install=1; done; if [ "$need_install" = 1 ]; then saved_route="$(ip route show default)"; ip link set eth0 down; for p in libmnl libnftnl iptables libgcc hickory-dns; do apk info -e "$p" >/dev/null 2>&1 || apk add --allow-untrusted --no-network "/iptables/$p.apk" || exit 1; done; ip link set eth0 up; ip route replace $saved_route; fi && '"$HICKORY_RULES"' && '"$HICKORY_START"' && exec '"$HEV_ENTRYPOINT"
          docker_parameters=($HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK -e LOG_LEVEL=$TUN_LOG_PARAM --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --mount type=bind,source=$PWD/iptables.apk,target=/iptables/iptables.apk --mount type=bind,source=$PWD/libmnl.apk,target=/iptables/libmnl.apk --mount type=bind,source=$PWD/libnftnl.apk,target=/iptables/libnftnl.apk $doh_volume --cap-add=NET_ADMIN $combined_ports -e SOCKS5_ADDR="$SOCKS_ADDR" -e SOCKS5_PORT="$SOCKS_PORT" -e SOCKS5_USERNAME="$SOCKS_USER" -e SOCKS5_PASSWORD="$SOCKS_PASS" -e ICMP='reply' --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --no-healthcheck --entrypoint sh ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION -c "$HEV_CMD")
        fi
        execute_docker_command "Proxy" "tun$UNIQUE_ID$i" "ghcr.io/heiher/hev-socks5-tunnel:$HEVSOCKS_VERSION" "${docker_parameters[@]}"
      else
        docker_parameters=($HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $CUSTOM_NETWORK -e LOGLEVEL=$TUN_LOG_PARAM -e PROXY=$proxy -e EXTRA_COMMANDS="$EXTRA_COMMANDS" --device /dev/net/tun $doh_volume --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --cap-add=NET_ADMIN $combined_ports xjasonlyu/tun2socks:$TUN2SOCKS_VERSION)
        execute_docker_command "Proxy" "tun$UNIQUE_ID$i" "xjasonlyu/tun2socks:$TUN2SOCKS_VERSION" "${docker_parameters[@]}"
      fi
    fi
  fi

  if [ "$START_ONLY" = true ]; then
    if [ "$vpn_enabled" = true ];then
      NETWORK_TUN="--network=container:gluetun$UNIQUE_ID$i"
    elif [ "$vpn_enabled" = false ];then
      NETWORK_TUN="--network=multi$UNIQUE_ID$i"
    elif [ $proxy ]; then
      NETWORK_TUN="--network=container:tun$UNIQUE_ID$i"
    else
      NETWORK_TUN=""
    fi
  fi

  # Assign IP address for multi IP
  if [[ $NETWORK_TUN == "--network=multi"* ]]; then
    local_IP_address="$proxy"
    localhost_address="$proxy"
  fi

  # Starting Mysterium container
  if [ "$MYSTERIUM" = true ]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull mysteriumnetwork/myst:latest
    fi
    local myst_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      mysterium_first_port=$(check_open_ports $mysterium_first_port)
      if ! expr "$mysterium_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $mysterium_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Mysterium node. Resolve or disable Mysterium to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      myst_port="-p $local_IP_address:$mysterium_first_port:4449"
    fi
    local myst_iptables="ip rule add to 10.182.0.0/16 lookup main priority 100 && "
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      myst_iptables="ip rule add to 10.182.0.0/16 lookup main priority 100 && iptables -t nat -A PREROUTING -p tcp --dport 4449 -j DNAT --to-destination 127.0.0.1:4449 && iptables -A FORWARD -p tcp -d 127.0.0.1 --dport 4449 -j ACCEPT && "
    fi
    if [ "$container_pulled" = false ]; then
      # Get the original entrypoint from the image instead of hardcoding it.
      # The service arguments are kept explicit, as the agreement flag is required by the script.
      myst_entrypoint=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}}' mysteriumnetwork/myst:latest)
      if [ -z "${myst_entrypoint// /}" ]; then
        echo -e "${RED}Could not read the entrypoint of mysteriumnetwork/myst:latest. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
    mkdir -p $PWD/$mysterium_data_folder/node$i
    sudo chmod -R 777 $PWD/$mysterium_data_folder/node$i
    docker_parameters=(--sysctl net.ipv4.conf.all.route_localnet=1 $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --cap-add=NET_ADMIN $NETWORK_TUN --mount type=bind,source=$PWD/$mysterium_data_folder/node$i,target=/var/lib/mysterium-node $myst_port --entrypoint sh mysteriumnetwork/myst:latest -c "${myst_iptables}exec $myst_entrypoint service --agreed-terms-and-conditions")
    execute_docker_command "Mysterium" "myst$UNIQUE_ID$i" "mysteriumnetwork/myst:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $mysterium_file in the same folder${NOCOLOUR}"
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$mysterium_first_port" |tee -a $mysterium_file
      mysterium_first_port=`expr $mysterium_first_port + 1`
    fi
  fi

  # Starting Uprock container
  if [ "$UPROCK" = true ]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull --platform=linux/amd64 ghcr.io/adfly8470/uprock/uprock@sha256:8de7b724d87d47fc0d5f1c192853565e3d4e9bb2f12a0e03d7613b170985dcf9
    fi
    local uprock_container_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      uprock_first_port=$(check_open_ports $uprock_first_port)
      if ! expr "$uprock_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $uprock_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Uprock. Resolve or disable Uprock to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      uprock_container_port="-p $local_IP_address:$uprock_first_port:5111"
    fi
    if [ "$container_pulled" = false ]; then
      # Get the original entrypoint and cmd from the image instead of hardcoding them
      uprock_cmd=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}} {{join .Config.Cmd " "}}' ghcr.io/adfly8470/uprock/uprock@sha256:8de7b724d87d47fc0d5f1c192853565e3d4e9bb2f12a0e03d7613b170985dcf9)
    fi
    docker_parameters=(--platform=linux/amd64 $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN $uprock_container_port \
  -e VNC_PORT=5722 \
  -e WEBSOCKIFY_PORT=5111 \
  -e VNC_PASSWORD="internetincome" \
  --entrypoint /bin/bash \
  ghcr.io/adfly8470/uprock/uprock@sha256:8de7b724d87d47fc0d5f1c192853565e3d4e9bb2f12a0e03d7613b170985dcf9 \
  -c "
    apt-get update -y && \
    apt-get install -y --no-install-recommends wget jq ca-certificates && \
    wget -q -O /tmp/update.json https://edge.uprock.com/v1/app-download/update.json && \
    DEB_URL=\$(jq -r '.platforms[] | select(.os == \"linux\" and .arch == \"amd64\") | .filename' /tmp/update.json) && \
    wget -q -O /tmp/uprockmining.deb \"\$DEB_URL\" && \
    dpkg -i /tmp/uprockmining.deb && \
    apt-get install -y --fix-broken --no-install-recommends && \
    rm /tmp/uprockmining.deb /tmp/update.json && \
    apt-get purge -y wget jq && \
    apt-get autoremove -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    exec $uprock_cmd
  ")
    execute_docker_command "Uprock" "uprock$UNIQUE_ID$i" "ghcr.io/adfly8470/uprock/uprock@sha256:8de7b724d87d47fc0d5f1c192853565e3d4e9bb2f12a0e03d7613b170985dcf9" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser${NOCOLOUR}"
    echo -e "${GREEN}Please wait at least one minute before accessing the URL to ensure the service is fully initialized.${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $uprock_file in the same folder${NOCOLOUR}"
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$uprock_first_port" |tee -a $uprock_file
      uprock_first_port=`expr $uprock_first_port + 1`
    fi
  fi

  # Starting Custom Firefox container
  if [[ "$CUSTOM_FIREFOX" = true  ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull jlesage/firefox:latest
    fi
    local cf_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      custom_firefox_first_port=$(check_open_ports $custom_firefox_first_port)
      if ! expr "$custom_firefox_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $custom_firefox_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Custom Firefox. Resolve or disable Custom Firefox to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      cf_port="-p $local_IP_address:$custom_firefox_first_port:5911"
    fi

    # Setting random window height and width for firefox
    if [ "$CUSTOM_FIREFOX_USE_RANDOM_DISPLAY" = true ]; then
      MIN_WIDTH=1280
      MIN_HEIGHT=1024
      WINDOW_WIDTH=$((RANDOM % (1920 - MIN_WIDTH + 1) + MIN_WIDTH))
      WINDOW_HEIGHT=$((RANDOM % (1080 - MIN_HEIGHT + 1) + MIN_HEIGHT))
      CUSTOM_FIREFOX_DISPLAY_PARAMETERS="-e DISPLAY_WIDTH=$WINDOW_WIDTH  -e DISPLAY_HEIGHT=$WINDOW_HEIGHT"
    fi

    mkdir -p $PWD/$custom_firefox_data_folder/data$i
    sudo chmod -R 777 $PWD/$custom_firefox_data_folder/data$i
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e KEEP_APP_RUNNING=1 $CUSTOM_FIREFOX_DISPLAY_PARAMETERS -e VNC_LISTENING_PORT=-1 -e WEB_LISTENING_PORT=5911 -e VNC_PASSWORD="internetincome" $cf_port --mount type=bind,source=$PWD/$custom_firefox_data_folder/data$i,target=/config jlesage/firefox:latest)
    execute_docker_command "Custom Firefox" "customfirefox$UNIQUE_ID$i" "jlesage/firefox:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $custom_firefox_file in the same folder${NOCOLOUR}"
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$custom_firefox_first_port" |tee -a $custom_firefox_file
      custom_firefox_first_port=`expr $custom_firefox_first_port + 1`
    fi
  fi

  # Starting Custom Chrome container
  if [[ "$CUSTOM_CHROME" = true ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull lscr.io/linuxserver/chromium:latest
    fi
    local cc_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      custom_chrome_first_port=$(check_open_ports $custom_chrome_first_port)
      if ! expr "$custom_chrome_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $custom_chrome_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Custom Chrome. Resolve or disable Custom Chrome to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      cc_port="-p $local_IP_address:$custom_chrome_first_port:3200 "
    fi

    mkdir -p $PWD/$custom_chrome_data_folder/data$i
    sudo chown -R 911:911 $PWD/$custom_chrome_data_folder/data$i
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --security-opt seccomp=unconfined -e TZ=Etc/UTC   -e CUSTOM_HTTPS_PORT=3201 -e CUSTOM_PORT=3200 -e CUSTOM_USER="internetincome" -e PASSWORD="internetincome" --shm-size="1gb" $cc_port --mount type=bind,source=$PWD/$custom_chrome_data_folder/data$i,target=/config lscr.io/linuxserver/chromium:latest)
    execute_docker_command "Custom Chrome" "customchrome$UNIQUE_ID$i" "lscr.io/linuxserver/chromium:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $custom_chrome_file in the same folder${NOCOLOUR}"
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$custom_chrome_first_port" |tee -a $custom_chrome_file
      custom_chrome_first_port=`expr $custom_chrome_first_port + 1`
    fi
  fi

  # Starting Ebesucher Firefox container
  if [[ $EBESUCHER_USERNAME && "$EBESUCHER_USE_CHROME" != true  ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Kindly use custom chrome or custom firefox and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    if [ "$container_pulled" = false ]; then
      sudo docker pull jlesage/firefox:latest

      # Download the firefox profile if not present
      if [ ! -f "$PWD/$firefox_profile_zipfile" ];then
        echo -e "${YELLOW}Downloading firefox profile data..${NOCOLOUR}"
        download_file https://github.com/engageub/InternetIncome/releases/download/profiledata/firefoxprofiledata.zip "$firefox_profile_zipfile"
      fi

      # Exit, if firefox profile zip file is missing
      if [ $? -ne 0 ] || [ ! -s "$PWD/$firefox_profile_zipfile" ]; then
        rm  "$PWD/$firefox_profile_zipfile"
        echo -e "${RED}Firefox profile file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      # Unzip the file
      unzip -o $firefox_profile_zipfile

      # Exit, if firefox profile data is missing
      if [ ! -d "$PWD/$firefox_profile_data" ];then
        echo -e "${RED}Firefox Data folder does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/firefox --network none docker:cli /bin/sh -c 'cd /firefox && chmod +x /firefox/restart.sh && while true; do sleep 3600; /firefox/restart.sh --restartFirefox; done')
      execute_docker_command "Firefox Restart" "dind$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"
    fi

    # Create folder and copy files
    mkdir -p $PWD/$firefox_data_folder/data$i
    sudo chmod -R 777 $PWD/$firefox_profile_data
    cp -r $PWD/$firefox_profile_data/* $PWD/$firefox_data_folder/data$i/
    sudo chmod -R 777 $PWD/$firefox_data_folder/data$i
    local eb_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port)
      if ! expr "$ebesucher_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $ebesucher_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Ebesucher. Resolve or disable Ebesucher to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      eb_port="-p $local_IP_address:$ebesucher_first_port:5800"
    fi

    # Setting random window height and width for firefox
    if [ "$EBESUCHER_USE_RANDOM_DISPLAY" = true ]; then
      MIN_WIDTH=1280
      MIN_HEIGHT=1024
      WINDOW_WIDTH=$((RANDOM % (1920 - MIN_WIDTH + 1) + MIN_WIDTH))
      WINDOW_HEIGHT=$((RANDOM % (1080 - MIN_HEIGHT + 1) + MIN_HEIGHT))
      DISPLAY_PARAMETERS="-e DISPLAY_WIDTH=$WINDOW_WIDTH  -e DISPLAY_HEIGHT=$WINDOW_HEIGHT"
    fi

    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e KEEP_APP_RUNNING=1 -e FF_OPEN_URL="https://www.ebesucher.com/surfbar/$EBESUCHER_USERNAME" $DISPLAY_PARAMETERS -e VNC_LISTENING_PORT=-1 -e VNC_PASSWORD="internetincome" --mount type=bind,source=$PWD/$firefox_data_folder/data$i,target=/config $eb_port jlesage/firefox:latest)
    execute_docker_command "Ebesucher" "ebesucher$UNIQUE_ID$i" "jlesage/firefox:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $ebesucher_file in the same folder${NOCOLOUR}"
    echo "ebesucher$UNIQUE_ID$i" | tee -a $firefox_containers_file
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$ebesucher_first_port" |tee -a $ebesucher_file
      ebesucher_first_port=`expr $ebesucher_first_port + 1`
    fi
  fi

# Starting Ebesucher Chrome container
  if [[ $EBESUCHER_USERNAME && "$EBESUCHER_USE_CHROME" = true ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Kindly use custom chrome or custom firefox and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    if [ "$container_pulled" = false ]; then
      sudo docker pull lscr.io/linuxserver/chromium:latest

      # Download the chrome profile if not present
      if [ ! -f "$PWD/$chrome_profile_zipfile" ];then
        echo -e "${YELLOW}Downloading chrome profile data..${NOCOLOUR}"
        download_file https://github.com/engageub/InternetIncome/releases/download/profiledata/chromeprofiledata.zip "$chrome_profile_zipfile"
      fi

      # Exit, if chrome profile zip file is missing
      if [ $? -ne 0 ] || [ ! -s "$PWD/$chrome_profile_zipfile" ]; then
        rm  "$PWD/$chrome_profile_zipfile"
        echo -e "${RED}Chrome profile file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      # Unzip the file
      unzip -o $chrome_profile_zipfile

      # Exit, if chrome profile data is missing
      if [ ! -d "$PWD/$chrome_profile_data" ];then
        echo -e "${RED}Chrome Data folder does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/chrome --network none docker:cli /bin/sh -c 'cd /chrome && chmod +x /chrome/restart.sh && while true; do sleep 3600; /chrome/restart.sh --restartChrome; done')
      execute_docker_command "Chrome Restart" "dind$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"
    fi

    # Create folder and copy files
    mkdir -p $PWD/$chrome_data_folder/data$i
    sudo chown -R 911:911 $PWD/$chrome_profile_data
    sudo cp -r $PWD/$chrome_profile_data $PWD/$chrome_data_folder/data$i
    sudo chown -R 911:911 $PWD/$chrome_data_folder/data$i
    local eb_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port)
      if ! expr "$ebesucher_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $ebesucher_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Ebesucher. Resolve or disable Ebesucher to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      eb_port="-p $local_IP_address:$ebesucher_first_port:3000 "
    fi

    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --security-opt seccomp=unconfined -e TZ=Etc/UTC -e CHROME_CLI="https://www.ebesucher.com/surfbar/$EBESUCHER_USERNAME" -e CUSTOM_USER="internetincome" -e PASSWORD="internetincome" --mount type=bind,source=$PWD/$chrome_data_folder/data$i/$chrome_profile_data,target=/config --shm-size="1gb" $eb_port lscr.io/linuxserver/chromium:latest)
    execute_docker_command "Ebesucher" "ebesucher$UNIQUE_ID$i" "lscr.io/linuxserver/chromium:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $ebesucher_file in the same folder${NOCOLOUR}"
    echo "ebesucher$UNIQUE_ID$i" | tee -a $chrome_containers_file
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$ebesucher_first_port" |tee -a $ebesucher_file
      ebesucher_first_port=`expr $ebesucher_first_port + 1`
    fi
  fi

  # Starting Adnade Firefox container
  if [[ $ADNADE_USERNAME && "$ADNADE_USE_CHROME" != true  ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Kindly use custom chrome or custom firefox and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    if [ "$container_pulled" = false ]; then
      sudo docker pull jlesage/firefox

      # Download the firefox profile if not present
      if [ ! -f "$PWD/$firefox_profile_zipfile" ];then
        echo -e "${YELLOW}Downloading firefox profile data..${NOCOLOUR}"
        download_file https://github.com/engageub/InternetIncome/releases/download/profiledata/firefoxprofiledata.zip "$firefox_profile_zipfile"
      fi

      # Exit, if firefox profile zip file is missing
      if [ $? -ne 0 ] || [ ! -s "$PWD/$firefox_profile_zipfile" ]; then
        rm  "$PWD/$firefox_profile_zipfile"
        echo -e "${RED}Firefox profile file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      # Unzip the file
      unzip -o $firefox_profile_zipfile

      # Exit, if firefox profile data is missing
      if [ ! -d "$PWD/$firefox_profile_data" ];then
        echo -e "${RED}Firefox Data folder does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/firefox --network none docker:cli /bin/sh -c 'cd /firefox && chmod +x /firefox/restart.sh && while true; do sleep 7200; /firefox/restart.sh --restartAdnadeFirefox; done')
      execute_docker_command "Adnade Firefox Restart" "adnadedind$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"
    fi

    # Create folder and copy files
    mkdir -p $PWD/$adnade_data_folder/data$i
    sudo chmod -R 777 $PWD/$firefox_profile_data
    cp -r $PWD/$firefox_profile_data/* $PWD/$adnade_data_folder/data$i/
    sudo chmod -R 777 $PWD/$adnade_data_folder/data$i
    local ad_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      adnade_first_port=$(check_open_ports $adnade_first_port)
      if ! expr "$adnade_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $adnade_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Adnade Firefox. Resolve or disable Adnade to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      ad_port="-p $local_IP_address:$adnade_first_port:5900"
    fi

    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e FF_CUSTOM_ARGS="--private-window" -e FF_OPEN_URL="https://adnade.net/view.php?user=$ADNADE_USERNAME&multi=4" -e VNC_LISTENING_PORT=-1 -e WEB_LISTENING_PORT=5900 -e VNC_PASSWORD="internetincome" --mount type=bind,source=$PWD/$adnade_data_folder/data$i,target=/config $ad_port jlesage/firefox:latest)
    execute_docker_command "Adnade" "adnade$UNIQUE_ID$i" "jlesage/firefox:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $adnade_file in the same folder${NOCOLOUR}"
    echo "adnade$UNIQUE_ID$i" | tee -a $adnade_containers_file
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$adnade_first_port" |tee -a $adnade_file
      adnade_first_port=`expr $adnade_first_port + 1`
    fi
  fi

  # Starting Adnade Chrome container
  if [[ $ADNADE_USERNAME && "$ADNADE_USE_CHROME" = true ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Kindly use custom chrome or custom firefox and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    if [ "$container_pulled" = false ]; then
      sudo docker pull lscr.io/linuxserver/chromium:latest

      # Download the chrome profile if not present
      if [ ! -f "$PWD/$chrome_profile_zipfile" ];then
        echo -e "${YELLOW}Downloading chrome profile data..${NOCOLOUR}"
        download_file https://github.com/engageub/InternetIncome/releases/download/profiledata/chromeprofiledata.zip "$chrome_profile_zipfile"
      fi

      # Exit, if chrome profile zip file is missing
      if [ $? -ne 0 ] || [ ! -s "$PWD/$chrome_profile_zipfile" ]; then
        rm "$PWD/$chrome_profile_zipfile"
        echo -e "${RED}Chrome profile file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      # Unzip the file
      unzip -o $chrome_profile_zipfile

      # Exit, if chrome profile data is missing
      if [ ! -d "$PWD/$chrome_profile_data" ];then
        echo -e "${RED}Chrome Data folder does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/chrome --network none docker:cli /bin/sh -c 'cd /chrome && chmod +x /chrome/restart.sh && while true; do sleep 7200; /chrome/restart.sh --restartAdnade; done')
      execute_docker_command "Adnade Restart" "dindAdnade$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"

    fi

    # Create folder and copy files
    mkdir -p $PWD/$adnade_data_folder/data$i
    sudo chown -R 911:911 $PWD/$chrome_profile_data
    sudo cp -r $PWD/$chrome_profile_data $PWD/$adnade_data_folder/data$i
    sudo chown -R 911:911 $PWD/$adnade_data_folder/data$i
    local ad_port
    if [ "$CLOSE_ALL_PORTS" != true ] && { [[ ! $proxy ]] || [ "$vpn_enabled" = false ]; }; then
      adnade_first_port=$(check_open_ports $adnade_first_port)
      if ! expr "$adnade_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $adnade_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Adnade. Resolve or disable Adnade to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      ad_port="-p $local_IP_address:$adnade_first_port:3500 "
    fi

    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --security-opt seccomp=unconfined -e TZ=Etc/UTC -e CUSTOM_HTTPS_PORT=3501 -e CUSTOM_PORT=3500 -e CHROME_CLI="--incognito https://adnade.net/view.php?user=$ADNADE_USERNAME&multi=4" -e CUSTOM_USER="internetincome" -e PASSWORD="internetincome" --mount type=bind,source=$PWD/$adnade_data_folder/data$i/$chrome_profile_data,target=/config --shm-size="1gb" $ad_port lscr.io/linuxserver/chromium:latest)
    execute_docker_command "Adnade" "adnade$UNIQUE_ID$i" "lscr.io/linuxserver/chromium:latest" "${docker_parameters[@]}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $adnade_file in the same folder${NOCOLOUR}"
    echo "adnade$UNIQUE_ID$i" | tee -a $adnade_containers_file
    if [ "$CLOSE_ALL_PORTS" != true ]; then
      echo "http://$localhost_address:$adnade_first_port" |tee -a $adnade_file
      adnade_first_port=`expr $adnade_first_port + 1`
    fi
  fi

  # Starting BitPing container
  if [[ $BITPING_EMAIL && $BITPING_PASSWORD ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull bitping/bitpingd:latest
    fi
    # Create bitping folder
    mkdir -p $PWD/$bitping_data_folder/data$i/.bitpingd
    sudo chmod -R 777 $PWD/$bitping_data_folder/data$i/.bitpingd
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --mount type=bind,source=$PWD/$bitping_data_folder/data$i/.bitpingd,target=/root/.bitpingd -e BITPING_EMAIL=$BITPING_EMAIL -e BITPING_PASSWORD=$BITPING_PASSWORD bitping/bitpingd:latest)
    execute_docker_command "BitPing" "bitping$UNIQUE_ID$i" "bitping/bitpingd:latest" "${docker_parameters[@]}"
  fi

  # Starting Repocket container
  if [[ $REPOCKET_API ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull repocket/repocket:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e RP_API_KEY=$REPOCKET_API repocket/repocket:latest)
    execute_docker_command "Repocket" "repocket$UNIQUE_ID$i" "repocket/repocket:latest" "${docker_parameters[@]}"
  fi

  # Starting Traffmonetizer container
  if [[ $TRAFFMONETIZER_TOKEN ]]; then
    if [ "$CPU_ARCH" == "aarch64" ] || [ "$CPU_ARCH" == "arm64" ]; then
      traffmonetizer_image="traffmonetizer/cli_v2:arm64v8"
    elif [ "$CPU_ARCH" == "armv7l" ]; then
      traffmonetizer_image="traffmonetizer/cli_v2:arm32v7"
    else
      traffmonetizer_image="--platform=linux/amd64 traffmonetizer/cli_v2:latest"
    fi
    # Image name without the platform option, as recorded by docker
    traffmonetizer_image_name="${traffmonetizer_image##* }"
    traffmonetizer_env="-e HOME=/var/lib/tm"
    if [ "$container_pulled" = false ]; then
      sudo docker pull $traffmonetizer_image
      if [[ "$TRAFFMONETIZER_ROUTER_MODE" = true && "$START_ONLY" != true ]]; then
        # Create the router first, it writes the bind addresses to the IP file
        local router_name="tmrouter$UNIQUE_ID"
        if [ "$router_created" != true ]; then
          create_IP_to_Proxy_router "$router_name"
          router_created=true
        fi
        # Create Traffmonetizer router folder
        mkdir -p $PWD/$traffmonetizer_data_folder/data-router
        sudo chmod -R 777 $PWD/$traffmonetizer_data_folder/data-router
        docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --network=container:$router_name $traffmonetizer_env --mount type=bind,source=$PWD/$traffmonetizer_data_folder/data-router,target=/var/lib/tm --mount type=bind,source=$PWD/$router_data_folder,target=/etc/tm,readonly $traffmonetizer_image --token $TRAFFMONETIZER_TOKEN --device-name $DEVICE_NAME --ips-file /etc/tm/$router_ips_file start accept)
        execute_docker_command "Traffmonetizer" "traffmon$UNIQUE_ID" "$traffmonetizer_image_name" "${docker_parameters[@]}"
      fi
    fi
    if [ "$TRAFFMONETIZER_ROUTER_MODE" != true ]; then
      mkdir -p $PWD/$traffmonetizer_data_folder/data$i
      sudo chmod -R 777 $PWD/$traffmonetizer_data_folder/data$i
      traffmonetizer_volume="--mount type=bind,source=$PWD/$traffmonetizer_data_folder/data$i,target=/var/lib/tm"
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN $traffmonetizer_env $traffmonetizer_volume $traffmonetizer_image --token $TRAFFMONETIZER_TOKEN --device-name $DEVICE_NAME$i start accept)
      execute_docker_command "Traffmonetizer" "traffmon$UNIQUE_ID$i" "$traffmonetizer_image_name" "${docker_parameters[@]}"
    fi
  fi

  # Starting IdlePay container
  if [[ $IDLEPAY_KEY ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/idlepay/idlepay:latest
      if [ "$IDLEPAY_PROXY_MODE" = true ]; then
        if [ ! -f "$proxies_file" ]; then
          echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
          exit 1
        fi
        # IdlePay accepts only http and socks5 proxies, without the protocol prefix:
        # host:port:user:pass, user:pass@host:port or host:port
        while IFS= read -r line || [[ -n "$line" ]]; do
          line=$(echo "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
          [[ -z "$line" || "$line" == \#* ]] && continue
          if [[ "$line" == http://* || "$line" == socks5://* ]]; then
            # Remove the protocol, keep the rest (credentials, host, port) untouched
            echo "${line#*://}" >> "$idlepay_proxies_file"
          fi
        done < "$proxies_file"
        if [ ! -s "$idlepay_proxies_file" ]; then
          echo -e "${RED}No http or socks5 proxies found in $proxies_file for IdlePay. Exiting..${NOCOLOUR}"
          exit 1
        fi
        # Use the direct connection along with the proxies only if both are enabled
        local IDLEPAY_DIRECT_MODE="off"
        if [[ "$USE_PROXIES" = true && "$USE_DIRECT_CONNECTION" = true ]]; then
          IDLEPAY_DIRECT_MODE="on"
        fi
        # Create IdlePay Proxy folder
        mkdir -p $PWD/$idlepay_data_folder/data-proxy
        sudo chmod -R 777 $PWD/$idlepay_data_folder/data-proxy
        [ -s $dnscrypt_proxy_idlepay ] || download_dnscrypt ghcr.io/idlepay/idlepay:latest $dnscrypt_proxy_idlepay
        [ -f $dnscrypt_config_file ] || create_dnscrypt_config
        local idlepay_cmd=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}} {{join .Config.Cmd " "}}' ghcr.io/idlepay/idlepay:latest)
        docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --cap-add=NET_ADMIN --mount type=bind,source=$PWD/$dnscrypt_proxy_idlepay,target=/proxy-dns/dnscrypt-proxy,readonly --mount type=bind,source=$PWD/$dnscrypt_config_file,target=/proxy-dns/dns-config.toml,readonly --mount type=bind,source=$PWD/$idlepay_data_folder/data-proxy,target=/etc/idlepay --mount type=bind,source=$PWD/$idlepay_proxies_file,target=/proxies.txt,readonly --hostname $DEVICE_NAME$i -e IDLEPAY_KEY=$IDLEPAY_KEY -e IDLEPAY_DIRECT=$IDLEPAY_DIRECT_MODE --entrypoint sh ghcr.io/idlepay/idlepay:latest -c "{ command -v iptables >/dev/null || apk add --no-cache iptables; } && iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && iptables -t nat -A OUTPUT -p tcp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && { /proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config.toml & pid=\$!; until netstat -lnu | grep -q '127.0.0.1:53 '; do kill -0 \$pid || exit 1; done; exec $idlepay_cmd; }")
        execute_docker_command "IdlePay" "idlepay$UNIQUE_ID$i" "ghcr.io/idlepay/idlepay:latest" "${docker_parameters[@]}"
      fi
    fi
    if [ "$IDLEPAY_PROXY_MODE" != true ]; then
      # Create IdlePay folder
      mkdir -p $PWD/$idlepay_data_folder/data$i
      sudo chmod -R 777 $PWD/$idlepay_data_folder/data$i
      local IDLEPAY_HOST_NAME
      if [[ "$NETWORK_TUN" == --network=multi* || -z "$proxy" ]]; then
        IDLEPAY_HOST_NAME="--hostname $DEVICE_NAME$i"
      fi
      docker_parameters=($IDLEPAY_HOST_NAME $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --mount type=bind,source=$PWD/$idlepay_data_folder/data$i,target=/etc/idlepay -e IDLEPAY_KEY=$IDLEPAY_KEY ghcr.io/idlepay/idlepay:latest)
      execute_docker_command "IdlePay" "idlepay$UNIQUE_ID$i" "ghcr.io/idlepay/idlepay:latest" "${docker_parameters[@]}"
    fi
  fi

  # Starting ProxyBase XYZ container
  if [[ $PROXYBASEXYZ_MNEMONIC ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/proxybasehq/proxybase-cli:latest
    fi
    if [[ "$PROXYBASEXYZ_PROXY_MODE" = true && -z "$i" ]]; then
      if [ ! -f "$proxies_file" ]; then
        echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi
      while IFS= read -r line || [[ -n "$line" ]]; do
        line=$(echo "$line" | sed 's/\r//g; s/^[[:space:]]*//; s/[[:space:]]*$//')
        [[ -z "$line" || "$line" == \#* ]] && continue
        if [[ "$line" != socks5://* ]]; then
          # Print only the protocol so credentials are not shown on the console
          if [[ "$line" == *://* ]]; then proto="${line%%://*}"; else proto="(none)"; fi
          continue
        fi
        echo "${line#socks5://}" >> "$proxybasexyz_proxies_file"
      done < "$proxies_file"
      if [ ! -s "$proxybasexyz_proxies_file" ]; then
        echo -e "${RED}No socks5 proxies found in $proxies_file for ProxyBase XYZ. Exiting..${NOCOLOUR}"
        exit 1
      fi
      # Use the direct connection along with the proxies only if both are enabled
      PROXYBASEXYZ_NO_DIRECT="true"
      if [[ "$USE_PROXIES" = true && "$USE_DIRECT_CONNECTION" = true ]]; then
        PROXYBASEXYZ_NO_DIRECT="false"
      fi
      mkdir -p $PWD/$proxybasexyz_data_folder/data-proxy
      sudo chmod -R 777 $PWD/$proxybasexyz_data_folder/data-proxy
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM -e MASTER_MNEMONIC="$PROXYBASEXYZ_MNEMONIC" -e PROXYBASE_HD_INDEX=0 -e PROXYBASE_NO_DIRECT="$PROXYBASEXYZ_NO_DIRECT" -e PROXYBASE_DIR=/data/proxybase --mount type=bind,source=$PWD/$proxybasexyz_data_folder/data-proxy,target=/data/proxybase --mount type=bind,source=$PWD/$proxybasexyz_proxies_file,target=/proxies.txt,readonly ghcr.io/proxybasehq/proxybase-cli:latest proxybase-cli seller start --upstream-file /proxies.txt)
      execute_docker_command "ProxyBase XYZ" "proxybasexyz$UNIQUE_ID" "ghcr.io/proxybasehq/proxybase-cli:latest" "${docker_parameters[@]}"
    fi
    if [[ "$PROXYBASEXYZ_PROXY_MODE" != true ]]; then
      mkdir -p $PWD/$proxybasexyz_data_folder/data$i
      sudo chmod -R 777 $PWD/$proxybasexyz_data_folder/data$i
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e MASTER_MNEMONIC="$PROXYBASEXYZ_MNEMONIC" -e PROXYBASE_HD_INDEX=0 -e PROXYBASE_NO_DIRECT=false -e PROXYBASE_DIR=/data/proxybase --mount type=bind,source=$PWD/$proxybasexyz_data_folder/data$i,target=/data/proxybase ghcr.io/proxybasehq/proxybase-cli:latest)
      execute_docker_command "ProxyBase XYZ" "proxybasexyz$UNIQUE_ID$i" "ghcr.io/proxybasehq/proxybase-cli:latest" "${docker_parameters[@]}"
    fi
  fi

  # Starting URnetwork container
  if [[ $UR_AUTH_TOKEN ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/urfoundation/meso-miner:latest
      # Create the default URnetwork folder that holds the master JWT
      mkdir -p $PWD/$urnetwork_data_folder/data/.urnetwork
      sudo chmod -R 777 $PWD/$urnetwork_data_folder/data/.urnetwork
      # Obtain the JWT once via the official URnetwork API and store it in the default folder
      # Reference: https://ur.io/docs-md/api.md — "Get a JWT from an auth code"
      if [ ! -f "$PWD/$urnetwork_data_folder/data/.urnetwork/jwt" ]; then
        echo -e "${YELLOW}Authenticating with URnetwork API..${NOCOLOUR}"
        API_RESPONSE=$(sudo docker run --rm $DNS_VOLUME --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 docker:cli sh -c "wget -qO- --header='Content-Type: application/json' --post-data='{\"auth_code\": \"$UR_AUTH_TOKEN\"}' https://api.bringyour.com/auth/code-login")
        if command -v jq >/dev/null 2>&1; then
          UR_JWT=$(echo "$API_RESPONSE" | jq -r '.by_jwt // empty')
        else
          UR_JWT=$(echo "$API_RESPONSE" | sed -n 's/.*"by_jwt"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
        fi
        if [[ -z "$UR_JWT" || "$UR_JWT" == "null" ]]; then
          echo -e "${RED}Failed to obtain JWT from URnetwork API. Response: $API_RESPONSE${NOCOLOUR}"
          echo -e "${RED}JWT file could not be generated for URnetwork. Exiting..${NOCOLOUR}"
          exit 1
        fi
        echo -n "$UR_JWT" > "$PWD/$urnetwork_data_folder/data/.urnetwork/jwt"
        echo -e "${GREEN}JWT written to $PWD/$urnetwork_data_folder/data/.urnetwork/jwt${NOCOLOUR}"
      fi
      if [ "$UR_NETWORK_PROXY_MODE" = true ]; then
        if [ -f "$proxies_file" ]; then
          SOCKS_PROXIES=()
          while IFS= read -r line; do
            # Skip empty lines
            [[ -z "$line" ]] && continue
            if [[ "$line" == socks5://* ]]; then
              # Remove socks5:// prefix for config format
              SOCKS_PROXY=$line
              # Strip scheme
              SOCKS_NO_SCHEME="${SOCKS_PROXY#socks5://}"
              # If auth exists, split it
              if [[ "$SOCKS_NO_SCHEME" == *@* ]]; then
                SOCKS_CREDS="${SOCKS_NO_SCHEME%@*}"
                SOCKS_HOSTPORT="${SOCKS_NO_SCHEME#*@}"
                SOCKS_USER="${SOCKS_CREDS%%:*}"
                SOCKS_PASS="${SOCKS_CREDS#*:}"
              else
                SOCKS_HOSTPORT="$SOCKS_NO_SCHEME"
                SOCKS_USER=""
                SOCKS_PASS=""
              fi
              SOCKS_ADDR="${SOCKS_HOSTPORT%%:*}"
              SOCKS_PORT="${SOCKS_HOSTPORT##*:}"
              if [[ $SOCKS_USER && $SOCKS_PASS ]]; then
                echo "$SOCKS_ADDR:$SOCKS_PORT:$SOCKS_USER:$SOCKS_PASS" >> $ur_proxies_file
              else
                echo "$SOCKS_ADDR:$SOCKS_PORT" >> $ur_proxies_file
              fi
            fi
          done < "$proxies_file"
        fi
        if [ ! -f "$ur_proxies_file" ]; then
          echo -e "${RED}Proxies file $ur_proxies_file does not have socks5 proxies. Exiting..${NOCOLOUR}"
          exit 1
        fi
        # Create the shared proxy data folder and copy the JWT only if it does not already exist
        mkdir -p $PWD/$urnetwork_data_folder/data-proxy/.urnetwork
        sudo chmod -R 777 $PWD/$urnetwork_data_folder/data-proxy/.urnetwork
        if [ ! -f "$PWD/$urnetwork_data_folder/data-proxy/.urnetwork/jwt" ]; then
          cp $PWD/$urnetwork_data_folder/data/.urnetwork/jwt $PWD/$urnetwork_data_folder/data-proxy/.urnetwork/jwt
          echo -e "${GREEN}JWT copied to $PWD/$urnetwork_data_folder/data-proxy/.urnetwork/jwt${NOCOLOUR}"
        else
          echo -e "${YELLOW}JWT already exists in $PWD/$urnetwork_data_folder/data-proxy/.urnetwork. Skipping copy..${NOCOLOUR}"
        fi
        # Use the direct connection along with the proxies only if both are enabled
        local UR_DIRECT_PARAM="-e DISABLE_DIRECT_IP=1"
        if [[ "$USE_PROXIES" = true && "$USE_DIRECT_CONNECTION" = true ]]; then
          UR_DIRECT_PARAM=""
        fi
		[ -s $dnscrypt_proxy_urnetwork ] || download_dnscrypt ghcr.io/urfoundation/meso-miner:latest $dnscrypt_proxy_urnetwork
        [ -f $dnscrypt_config_file ] || create_dnscrypt_config
        local urnetwork_cmd=$(sudo docker image inspect --format '{{join .Config.Entrypoint " "}} {{join .Config.Cmd " "}}' ghcr.io/urfoundation/meso-miner:latest)
        docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --cap-add=NET_ADMIN --cap-add=NET_RAW --sysctl net.ipv4.ip_forward=1 -e AUTH=authcode -e URNETWORK_PROFILE=auto -e URNETWORK_RAMLOGS=1 -e URNETWORK_EXTENDER_DNS53=off -e HOST_HOSTNAME=$DEVICE_NAME$i $UR_DIRECT_PARAM --mount type=bind,source=$PWD/$dnscrypt_proxy_urnetwork,target=/proxy-dns/dnscrypt-proxy,readonly --mount type=bind,source=$PWD/$dnscrypt_config_file,target=/proxy-dns/dns-config.toml,readonly --mount type=bind,source=$PWD/$urnetwork_data_folder/data-proxy/.urnetwork,target=/root/.urnetwork --mount type=bind,source=$PWD/$ur_proxies_file,target=/app/proxy.txt --no-healthcheck --entrypoint sh ghcr.io/urfoundation/meso-miner:latest -c "{ command -v iptables >/dev/null || apk add --no-cache iptables; } && iptables -t nat -A OUTPUT -p udp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && iptables -t nat -A OUTPUT -p tcp --dport 53 -j DNAT --to-destination 127.0.0.1:53 && { /proxy-dns/dnscrypt-proxy -config /proxy-dns/dns-config.toml & pid=\$!; until netstat -lnu | grep -q '127.0.0.1:53 '; do kill -0 \$pid || exit 1; done; exec $urnetwork_cmd; }")
        execute_docker_command "URnetwork" "urnetwork$UNIQUE_ID$i" "ghcr.io/urfoundation/meso-miner:latest" "${docker_parameters[@]}"
      fi
    fi
    if [ "$UR_NETWORK_PROXY_MODE" != true ]; then
      # Create the per-instance data folder and copy the JWT only if it does not already exist
      mkdir -p $PWD/$urnetwork_data_folder/data$i/.urnetwork
      sudo chmod -R 777 $PWD/$urnetwork_data_folder/data$i/.urnetwork
      if [ ! -f "$PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt" ]; then
        cp $PWD/$urnetwork_data_folder/data/.urnetwork/jwt $PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt
        echo -e "${GREEN}JWT copied to $PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt${NOCOLOUR}"
      else
        echo -e "${YELLOW}JWT already exists in $PWD/$urnetwork_data_folder/data$i/.urnetwork. Skipping copy..${NOCOLOUR}"
      fi
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --cap-add=NET_ADMIN --cap-add=NET_RAW --sysctl net.ipv4.ip_forward=1 -e AUTH=authcode -e URNETWORK_PROFILE=auto -e URNETWORK_RAMLOGS=1 -e HOST_HOSTNAME=$DEVICE_NAME$i --mount type=bind,source=$PWD/$urnetwork_data_folder/data$i/.urnetwork,target=/root/.urnetwork --no-healthcheck ghcr.io/urfoundation/meso-miner:latest)
      execute_docker_command "URnetwork" "urnetwork$UNIQUE_ID$i" "ghcr.io/urfoundation/meso-miner:latest" "${docker_parameters[@]}"
    fi
  fi

  # Starting Depin Chrome Extensions container
  if [[ $GRASS_EMAIL && $GRASS_PASSWORD ]] || [[ $GRADIENT_EMAIL && $GRADIENT_PASSWORD ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull carbon2029/dockweb:latest
    fi
    if [[ $GRASS_EMAIL && $GRASS_PASSWORD ]]; then
      grass_env="-e GRASS_USER=$GRASS_EMAIL -e GRASS_PASS=$GRASS_PASSWORD"
    fi
    if [[ $GRADIENT_EMAIL && $GRADIENT_PASSWORD ]]; then
      gradient_env="-e GRADIENT_EMAIL=$GRADIENT_EMAIL -e GRADIENT_PASS=$GRADIENT_PASSWORD"
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN $grass_env $gradient_env carbon2029/dockweb:latest)
    execute_docker_command "Depin Extensions" "depinext$UNIQUE_ID$i" "carbon2029/dockweb:latest" "${docker_parameters[@]}"
  fi

  # Starting Earn FM container
  if [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" != true ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull earnfm/earnfm-client:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e EARNFM_TOKEN=$EARN_FM_API earnfm/earnfm-client:latest)
    execute_docker_command "EarnFM" "earnfm$UNIQUE_ID$i" "earnfm/earnfm-client:latest" "${docker_parameters[@]}"
  fi

   # Starting Earn FM Fleetshare container
  if [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" = true ]]; then
    if [ "$container_pulled" = false ] && [ "$START_ONLY" != true ]; then
      sudo docker pull earnfm/fleetshare:latest
      # Create the router first, unless it already exists in this run
      local router_name="tmrouter$UNIQUE_ID"
      if [ "$router_created" != true ]; then
        create_IP_to_Proxy_router "$router_name"
        router_created=true
      fi

      # One /32 subnet for every bind IP of the router
      local earn_fm_subnets
      earn_fm_subnets=$(awk 'NF { printf "%s\"%s/32\"", separator, $1; separator=", " }' "$PWD/$router_data_folder/$router_ips_file")
      cat > "$earn_fm_config_file" <<-EOF
	{
	  "apiKey": "$EARN_FM_API",
	  "devices": {
	    "subnets": [$earn_fm_subnets]
	  },
	  "print_debug": false
	}
	EOF
      if [ ! -s "$earn_fm_config_file" ]; then
        echo -e "${RED}Config file could not be generated for EarnFM Fleetshare. Exiting..${NOCOLOUR}"
        exit 1
      fi

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/earnfm --network none docker:cli /bin/sh -c 'cd /earnfm && chmod +x /earnfm/restart.sh && while true; do sleep 86400; /earnfm/restart.sh --restartEarnFM; done')
      execute_docker_command "EarnFM Restart" "dindearnfm$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"

      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --network=container:$router_name --mount type=bind,source=$PWD/$earn_fm_config_file,target=/app/config.json,readonly earnfm/fleetshare:latest)
      execute_docker_command "EarnFM Fleetshare" "earnfm$UNIQUE_ID" "earnfm/fleetshare:latest" "${docker_parameters[@]}"
    fi
  fi

  # Starting NetYield container
  if [[ $NETYIELD_API_KEY ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull netyield/peer-client:latest
    fi
    # Create NetYield data folder
    mkdir -p $PWD/$netyield_data_folder/data$i
    sudo chmod -R 777 $PWD/$netyield_data_folder/data$i
    local NETYIELD_HOST_NAME
    if [[ "$NETWORK_TUN" == --network=multi* || -z "$proxy" ]]; then
      NETYIELD_HOST_NAME="--hostname $DEVICE_NAME$i"
    fi
    docker_parameters=($NETYIELD_HOST_NAME $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --read-only --tmpfs /tmp:size=16m,mode=1777 --cap-drop ALL --security-opt no-new-privileges:true -e NETYIELD_API_KEY=$NETYIELD_API_KEY --mount type=bind,source=$PWD/$netyield_data_folder/data$i,target=/var/lib/netyield netyield/peer-client:latest)
    execute_docker_command "NetYield" "netyield$UNIQUE_ID$i" "netyield/peer-client:latest" "${docker_parameters[@]}"
  fi

  # Starting ProxyRack container
  if [[ $PROXYRACK_API ]]; then
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for ProxyRack. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'A-F0-9' | dd bs=1 count=64 2>/dev/null`
      if [ ${#RANDOM_ID} -ne 64 ]; then
        echo -e "${RED}Failed to generate a valid RANDOM_ID for ProxyRack (expected 64 characters, got ${#RANDOM_ID}). Exiting..${NOCOLOUR}"
        exit 1
      fi
      if [ -f $proxyrack_file ]; then
        if ! grep -qF "$RANDOM_ID" "$proxyrack_file"; then
          break
        fi
      else
        break;
      fi
    done
    if [ "$container_pulled" = false ]; then
      sudo docker pull --platform=linux/amd64 proxyrack/pop:latest
    fi
    sequence=$i
    if [ "$USE_DIRECT_CONNECTION" = true ]; then
      sequence=$((1 + i))
    fi
    proxyrack_uuid_is_new=false
    if [ -f $proxyrack_file ] && proxyrack_uuid=$(sed "${sequence}q;d" $proxyrack_file);then
      if [[ ! $proxyrack_uuid ]];then
        proxyrack_uuid=$RANDOM_ID
        proxyrack_uuid_is_new=true
      fi
    else
      proxyrack_uuid=$RANDOM_ID
      proxyrack_uuid_is_new=true
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --platform=linux/amd64 $NETWORK_TUN -e UUID=$proxyrack_uuid -e DEVICE_NAME=$DEVICE_NAME$i -e API_KEY=$PROXYRACK_API proxyrack/pop:latest)
    execute_docker_command "ProxyRack" "proxyrack$UNIQUE_ID$i" "proxyrack/pop:latest" "${docker_parameters[@]}"
    # Save and print the UUID only after the container has started
    if [ "$proxyrack_uuid_is_new" = true ]; then
      printf "%s\n" "$proxyrack_uuid" | tee -a $proxyrack_file
      echo "Proxyrack UUID is newly created and saved to $proxyrack_file"
    else
      echo $proxyrack_uuid
      echo "Proxyrack UUID already exists, using the existing UUID from $proxyrack_file"
    fi
    echo -e "${GREEN}Device is automatically addded to your proxyrack dashboard after 5 minutes${NOCOLOUR}"
    echo -e "${GREEN}You will find the uuids in the file $proxyrack_file in the same folder${NOCOLOUR}"
  fi
  # Starting ProxyBase container
  if [[ "$PROXYBASE_ACCOUNT_ID" ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/proxybaseorg/peer-cli:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN ghcr.io/proxybaseorg/peer-cli:latest $PROXYBASE_ACCOUNT_ID $DEVICE_NAME$i)
    execute_docker_command "ProxyBase" "proxybase$UNIQUE_ID$i" "ghcr.io/proxybaseorg/peer-cli:latest" "${docker_parameters[@]}"
  fi

  # Starting IPRoyals pawns container
  if [[ $IPROYALS_EMAIL && $IPROYALS_PASSWORD ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull iproyal/pawns-cli:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN iproyal/pawns-cli:latest -email=$IPROYALS_EMAIL -password=$IPROYALS_PASSWORD -device-name=$DEVICE_NAME$i -device-id=$DEVICE_NAME$i -accept-tos)
    execute_docker_command "IPRoyals" "pawns$UNIQUE_ID$i" "iproyal/pawns-cli:latest" "${docker_parameters[@]}"
  fi

  # Starting Wipter container
  if [[ $WIPTER_EMAIL && $WIPTER_PASSWORD ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/techroy23/docker-wipter:latest
    fi
    local WIPTER_HOST_NAME
    if [[ "$NETWORK_TUN" == --network=multi* || -z "$proxy" ]]; then
      WIPTER_HOST_NAME="--hostname $DEVICE_NAME$i"
    fi
    # Create Wipter data folder
    mkdir -p $PWD/$wipter_data_folder/data$i
    sudo chmod -R 777 $PWD/$wipter_data_folder/data$i
    docker_parameters=($WIPTER_HOST_NAME $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e WIPTER_EMAIL=$WIPTER_EMAIL -e WIPTER_PASSWORD=$WIPTER_PASSWORD --mount type=bind,source=$PWD/$wipter_data_folder/data$i,target=/root ghcr.io/techroy23/docker-wipter:latest)
    execute_docker_command "Wipter" "wipter$UNIQUE_ID$i" "ghcr.io/techroy23/docker-wipter:latest" "${docker_parameters[@]}"
  fi

  # Starting Honeygain container
  if [[ $HONEYGAIN_EMAIL && $HONEYGAIN_PASSWORD ]]; then
    if [ "$honeygain_count" -ge "$HONEYGAIN_DEVICE_LIMIT" ]; then
      # Print the message only once, on the first skipped instance
      if [ "$honeygain_count" -eq "$HONEYGAIN_DEVICE_LIMIT" ]; then
        echo -e "${YELLOW}Honeygain device limit is $HONEYGAIN_DEVICE_LIMIT. Not running more than $HONEYGAIN_DEVICE_LIMIT Honeygain containers. Continuing with other containers..${NOCOLOUR}"
        honeygain_count=$(($honeygain_count+1))
      fi
    else
      if [[ $NETWORK_TUN ]]; then
        if [ "$CPU_ARCH" == "x86_64" ] || [ "$CPU_ARCH" == "amd64" ]; then
          honeygain_image="honeygain/honeygain:0.6.6"
        else
          honeygain_image="honeygain/honeygain:latest"
        fi
      else
        honeygain_image="honeygain/honeygain:latest"
      fi
      if [ "$container_pulled" = false ]; then
        sudo docker pull $honeygain_image
      fi
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN $honeygain_image -tou-accept -email $HONEYGAIN_EMAIL -pass $HONEYGAIN_PASSWORD -device $DEVICE_NAME$i)
      execute_docker_command "Honeygain" "honey$UNIQUE_ID$i" "$honeygain_image" "${docker_parameters[@]}"
      honeygain_count=$(($honeygain_count+1))
    fi
  fi
  # Starting Honeygain Pot container
  if [[ $HONEYGAIN_EMAIL && $HONEYGAIN_PASSWORD && "$HONEYGAIN_POT" = true ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/xterna/honeygain-pot:latest
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e EMAIL=$HONEYGAIN_EMAIL -e PASSWORD=$HONEYGAIN_PASSWORD ghcr.io/xterna/honeygain-pot:latest)
      execute_docker_command "HoneygainPot" "honeygainpot$UNIQUE_ID$i" "ghcr.io/xterna/honeygain-pot:latest" "${docker_parameters[@]}"
    fi
  fi

  # Starting Titan Network container
  if [[ $TITAN_HASH ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull nezha123/titan-edge:latest
      mkdir -p $PWD/$titan_data_folder/data$i
      sudo chmod -R 777 $PWD/$titan_data_folder/data$i
      titan_volume="--mount type=bind,source=$PWD/$titan_data_folder/data$i,target=/root/.titanedge"
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN $titan_volume nezha123/titan-edge:latest)
      execute_docker_command "TitanNetwork" "titan$UNIQUE_ID$i" "nezha123/titan-edge:latest" "${docker_parameters[@]}"
      sleep 5
      sudo docker run --rm -it $titan_volume nezha123/titan-edge bind --hash=$TITAN_HASH https://api-test1.container1.titannet.io/api/v2/device/binding
      echo -e "${GREEN}The current script is designed to support only a single device for the Titan Network. Please create a new folder, download the InternetIncome script, and add the appropriate hash for the new device.${NOCOLOUR}"
    fi
  fi

  # Starting AntGain container
  if [[ $ANTGAIN_API_KEY ]]; then
    if [ "$container_pulled" = false ]; then
      if ! command -v uuidgen &> /dev/null; then
        echo -e "${RED}uuidgen is not installed. Attempting to install it...${NOCOLOUR}"
        sudo apt-get update && sudo apt-get -y install uuid-runtime
      fi
      sudo docker pull pinors/antgain-cli:latest
    fi
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for Antgain. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=$(uuidgen | tr '[:upper:]' '[:lower:]')
      if [[ ! $RANDOM_ID ]]; then
        echo -e "${RED}Unable to install uuidgen automatically. Please install it manually and try again. Exiting...${NOCOLOUR}"
        exit 1;
      fi
      if [ ${#RANDOM_ID} -ne 36 ]; then
        echo -e "${RED}Failed to generate a valid RANDOM_ID for AntGain (expected 36 characters, got ${#RANDOM_ID}). Exiting..${NOCOLOUR}"
        exit 1
      fi
      if [ -f $antgain_file ]; then
        if ! grep -qF "$RANDOM_ID" "$antgain_file"; then
          break
        fi
      else
        break;
      fi
    done
    sequence=$i
    if [ "$USE_DIRECT_CONNECTION" = true ]; then
      sequence=$((1 + i))
    fi
    antgain_uuid_is_new=false
    if [ -f $antgain_file ] && antgain_uuid=$(sed "${sequence}q;d" $antgain_file);then
      if [[ ! $antgain_uuid ]];then
        antgain_uuid=$RANDOM_ID
        antgain_uuid_is_new=true
      fi
    else
      antgain_uuid=$RANDOM_ID
      antgain_uuid_is_new=true
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e ANTGAIN_DEVICE_ID=$antgain_uuid -e ANTGAIN_API_KEY=$ANTGAIN_API_KEY --no-healthcheck pinors/antgain-cli:latest run)
    execute_docker_command "AntGain" "antgain$UNIQUE_ID$i" "pinors/antgain-cli:latest" "${docker_parameters[@]}"
    # Save and print the UUID only after the container has started
    if [ "$antgain_uuid_is_new" = true ]; then
      printf "%s\n" "$antgain_uuid" | tee -a $antgain_file
      echo "Antgain UUID is newly created and saved to $antgain_file"
    else
      echo $antgain_uuid
      echo "Antgain UUID already exists, using the existing UUID from $antgain_file"
    fi
    echo -e "${GREEN}Device is automatically addded to your antgain dashboard after few minutes${NOCOLOUR}"
    echo -e "${GREEN}You will find the uuids in the file $antgain_file in the same folder${NOCOLOUR}"
  fi

  # Starting Peer2Profit container
  if [[ $PEER2PROFIT_EMAIL ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull --platform=linux/amd64 enwaiax/peer2profit:latest
    fi
    docker_parameters=(--platform=linux/amd64 $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e email=$PEER2PROFIT_EMAIL enwaiax/peer2profit:latest)
    execute_docker_command "Peer2Profit" "peer2profit$UNIQUE_ID$i" "enwaiax/peer2profit:latest" "${docker_parameters[@]}"
  fi

  # Starting Nodepay container
  if [[ $NP_COOKIE ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull kellphy/nodepay:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e NP_COOKIE=$NP_COOKIE kellphy/nodepay:latest)
    execute_docker_command "Nodepay" "nodepay$UNIQUE_ID$i" "kellphy/nodepay:latest" "${docker_parameters[@]}"
  fi

  # Starting PacketStream container
  if [[ $PACKETSTREAM_CID ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull packetstream/psclient:latest
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e CID=$PACKETSTREAM_CID packetstream/psclient:latest)
    execute_docker_command "PacketStream" "packetstream$UNIQUE_ID$i" "packetstream/psclient:latest" "${docker_parameters[@]}"
  fi

  # Starting Proxylite container
  if [[ $PROXYLITE_USER_ID ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull proxylite/proxyservice:latest
      docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/proxylite --network none docker:cli /bin/sh -c 'cd /proxylite && chmod +x /proxylite/restart.sh && while true; do sleep 86400; /proxylite/restart.sh --restartProxylite; done')
      execute_docker_command "Proxylite Restart" "dindproxylite$UNIQUE_ID$i" "docker:cli" "${docker_parameters[@]}"
    fi
    docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN -e USER_ID=$PROXYLITE_USER_ID proxylite/proxyservice:latest)
    execute_docker_command "Proxylite" "proxylite$UNIQUE_ID$i" "proxylite/proxyservice:latest" "${docker_parameters[@]}"
  fi

  # Starting Earnapp container
  if [ "$EARNAPP" = true ]; then
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for Earnapp. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'a-f0-9' | dd bs=1 count=32 2>/dev/null`
      if [ ${#RANDOM_ID} -ne 32 ]; then
        echo -e "${RED}Failed to generate a valid RANDOM_ID for Earnapp (expected 32 characters, got ${#RANDOM_ID}). Exiting..${NOCOLOUR}"
        exit 1
      fi
      if [ -f $earnapp_file ]; then
        if ! grep -qF "$RANDOM_ID" "$earnapp_file"; then
          break
        fi
      else
        break;
      fi
    done
    date_time=`date "+%D %T"`
    if [ "$container_pulled" = false ]; then
      sudo docker pull madereddy/earnapp:latest
    fi
    mkdir -p $PWD/$earnapp_data_folder/data$i
    sudo chmod -R 777 $PWD/$earnapp_data_folder/data$i
    sequence=$i
    if [ "$USE_DIRECT_CONNECTION" = true ]; then
      sequence=$((1 + i))
    fi
    uuid_is_new=false
    if [ -f $earnapp_file ] && uuid=$(sed "${sequence}q;d" $earnapp_file | grep -o 'https[^[:space:]]*'| sed 's/https:\/\/earnapp.com\/r\///g');then
      if [[ ! $uuid ]];then
        uuid=sdk-node-$RANDOM_ID
        uuid_is_new=true
      fi
    else
      uuid=sdk-node-$RANDOM_ID
      uuid_is_new=true
    fi
    local EARNAPP_PRIVILEGED
    if [[ "$USE_EARNAPP_PRIVILEGED" = true ]]; then
      EARNAPP_PRIVILEGED="--privileged"
    fi
    docker_parameters=($EARNAPP_PRIVILEGED $LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM $NETWORK_TUN --mount type=bind,source=$PWD/$earnapp_data_folder/data$i,target=/etc/earnapp -e EARNAPP_UUID=$uuid --no-healthcheck madereddy/earnapp:latest)
    execute_docker_command "Earnapp" "earnapp$UNIQUE_ID$i" "madereddy/earnapp:latest" "${docker_parameters[@]}"
    # Save and print the node URL only after the container has started
    if [ "$uuid_is_new" = true ]; then
      printf "$date_time https://earnapp.com/r/%s\n" "$uuid" | tee -a $earnapp_file
      echo "Earnapp UUID is newly created and saved to $earnapp_file"
    else
      echo "https://earnapp.com/r/$uuid"
      echo "Earnapp UUID already exists, using the existing UUID from $earnapp_file"
    fi
    echo -e "${GREEN}Copy the node url and paste in your earnapp dashboard${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $earnapp_file in the same folder${NOCOLOUR}"
  fi

  if [ "$AUTO_UPDATE_CONTAINERS" = true ]; then
    if [ "$container_pulled" = false ]; then
      # Check if watch tower container exists
      if ! sudo docker inspect internetincomewatchtower$UNIQUE_ID >/dev/null 2>&1; then
        sudo docker pull ghcr.io/nicholas-fedor/watchtower:nightly
        docker_parameters=($LOGS_PARAM $DNS_VOLUME $MAX_MEMORY_PARAM $MEMORY_RESERVATION_PARAM $MEMORY_SWAP_PARAM $CPU_PARAM -e WATCHTOWER_CLEANUP=true --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --no-healthcheck ghcr.io/nicholas-fedor/watchtower:nightly --scope $UNIQUE_ID --interval 86400)
        execute_docker_command "Internet Income Watch Tower" "internetincomewatchtower$UNIQUE_ID" "ghcr.io/nicholas-fedor/watchtower:nightly" "${docker_parameters[@]}"
      fi
    fi
  fi

  container_pulled=true
}

# Update and Install Docker
if [[ "$1" == "--install" ]]; then
  sudo apt-get update
  sudo apt-get -y install docker.io
  CPU_ARCH=`uname -m`
  if [ "$CPU_ARCH" == "aarch64" ] || [ "$CPU_ARCH" == "arm64" ]; then
    sudo docker run --privileged --rm tonistiigi/binfmt --install all
    sudo apt-get install qemu binfmt-support qemu-user-static
  fi
  # Check if Docker is installed
  if command -v docker &> /dev/null; then
    echo -e "${GREEN}Docker is installed.${NOCOLOUR}"
    docker --version
    exit 0
  else
    echo -e "${RED}Docker is not installed. There is a problem installing Docker.${NOCOLOUR}"
    echo "Please install Docker manually by following https://docs.docker.com/engine/install/"
    exit 1
  fi
fi

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
  echo -e "${RED}Docker is not installed, without which the script cannot start. Exiting..${NOCOLOUR}"
  echo -e "To install Docker, please run the following command\n"
  echo -e "${YELLOW}sudo bash internetIncome.sh --install${NOCOLOUR}\n"
  exit 1
fi

if [[ "$1" == "--startOnly" ]]; then
  shift   # remove --startOnly
  # Read -e arguments and export variables to the current shell
  while [[ $# -gt 0 ]]; do
    # Look only for -e
    if [[ "$1" == "-e" ]]; then
      shift
      line="$1"
      # Split the line at the first occurrence of =
      key="${line%%=*}"
      value="${line#*=}"
      # Trim leading and trailing whitespace from key and value
      key="${key%"${key##*[![:space:]]}"}"
      value="${value%"${value##*[![:space:]]}"}"
      # Ignore lines without a value after =
      if [[ -n $value ]]; then
          # Replace variables with their values
          value="$value"
          # Export the key-value pairs as variables
          export "$key"="$value"
      fi
    fi
    shift
  done
  # Setting Device name
  if [[ ! $DEVICE_NAME ]]; then
    echo -e "${RED}Device Name is not configured. Using default name ${NOCOLOUR}ubuntu"
    DEVICE_NAME=ubuntu
  fi
  # Check if connection state file exists
  if [ ! -f "$connection_state_file" ]; then
    echo -e "${RED}Required file $connection_state_file does not exist. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Check if container names file exists
  if [ ! -f "$container_names_file" ]; then
    echo -e "${RED}Required file $container_names_file does not exist. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Read the first line of the file
  CURRENT_ID=$(head -n 1 "$connection_state_file")
  if [ -n "$CURRENT_ID" ]; then
    UNIQUE_ID=$CURRENT_ID
  else
    echo -e "${RED}Unique ID is not present in $connection_state_file. Exiting..${NOCOLOUR}"
    exit 1
  fi
  START_ONLY=true
  if grep -q "DIRECT_CONNECTION_ENABLED" "$connection_state_file"; then
    start_containers
  fi
  i=0
  for container in `cat $container_names_file | grep ^gluetun`
  do
    i=`expr $i + 1`
    start_containers "$i" "$container" "true"
  done
  MULTI_IP_CONTAINER_COUNT=0
  if [ -f $networks_file ]; then
    # Count containers whose names start with 'multi'
    MULTI_IP_CONTAINER_COUNT=$(grep -c '^multi' "$networks_file")
  fi
  if [ "$MULTI_IP_CONTAINER_COUNT" -gt 0 ]; then
    # Check if container names file exists
    if [ ! -f "$multi_ip_file" ]; then
      echo -e "${RED}Required file $multi_ip_file does not exist. Exiting..${NOCOLOUR}"
      exit 1
    fi
    MULTI_IP_COUNT=0
    while IFS= read -r line || [ -n "$line" ]; do
      # Ignore lines starting with #
      if [[ "$line" =~ ^[^#].* ]]; then
        MULTI_IP_COUNT=$((MULTI_IP_COUNT + 1))
      fi
    done < $multi_ip_file
    # Check if both IP count and container count matches
    if [ "$MULTI_IP_CONTAINER_COUNT" -ne "$MULTI_IP_COUNT" ]; then
      echo -e "${RED}Multi IP Count does not match with the number of running containers. Exiting..${NOCOLOUR}"
      exit 1
    fi
    while IFS= read -r line || [ -n "$line" ]; do
      if [[ "$line" =~ ^[^#].* ]]; then
        i=`expr $i + 1`
        start_containers "$i" "$line" "false"
      fi
    done < $multi_ip_file
  fi
  for container in `cat $container_names_file | grep ^tun`
  do
    i=`expr $i + 1`
    start_containers "$i" "$container"
  done
  exit 0
fi

# Start the containers
if [[ "$1" == "--start" ]]; then
  echo -e "\n\nStarting.."
  STATUS=0;

  if [ ! -c /dev/urandom ] || [ ! -r /dev/urandom ]; then
    echo -e "${RED}/dev/urandom is missing or not a readable character device. Exiting..${NOCOLOUR}"
    exit 1
  fi

  # Unique ID
  UNIQUE_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'a-f0-9' | dd bs=1 count=32 2>/dev/null`

  if [ ${#UNIQUE_ID} -ne 32 ]; then
    echo -e "${RED}Failed to generate a valid UNIQUE_ID (expected 32 characters, got ${#UNIQUE_ID}). Exiting..${NOCOLOUR}"
    exit 1
  fi

  # Check if the required files are present
  for required_file in "${required_files[@]}"; do
    if [ ! -f "$required_file" ]; then
      echo -e "${RED}Required file $required_file does not exist. Exiting..${NOCOLOUR}"
      exit 1
    fi
  done

  # Check if previous files exist
  for file in "${files_to_be_removed[@]}"; do
    if [ -f "$file" ]; then
      echo -e "${RED}File $file still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  # Check if previous folders exist
  for folder in "${folders_to_be_removed[@]}"; do
    if [ -d "$folder" ]; then
      echo -e "${RED}Folder $folder still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  # Remove special character ^M and trim space from properties file
  sed -i 's/\r//g' $properties_file
  sed -i 's/^[ \t]*//;s/[ \t]*$//' $properties_file

  # CPU architecture to get docker images
  CPU_ARCH=`uname -m`

  # Write current PID to file
  echo "$$" > $process_id_file

  # Read the properties file and export variables to the current shell
  while IFS= read -r line; do
    # Ignore lines that start with #
    if [[ $line != '#'* ]]; then
        # Split the line at the first occurrence of =
        key="${line%%=*}"
        value="${line#*=}"
        # Trim leading and trailing whitespace from key and value
        key="${key%"${key##*[![:space:]]}"}"
        value="${value%"${value##*[![:space:]]}"}"
        # Ignore lines without a value after =
        if [[ -n $value ]]; then
            # Replace variables with their values
            value=$(eval "echo $value")
            # Export the key-value pairs as variables
            export "$key"="$value"
        fi
    fi
  done < $properties_file

  # Setting Device name
  if [[ ! $DEVICE_NAME ]]; then
    echo -e "${RED}Device Name is not configured. Using default name ${NOCOLOUR}ubuntu"
    DEVICE_NAME=ubuntu
  fi


  # Check if any enabled application needs a network container or runs in proxy mode
  if is_tun_required; then
    TUN_CONTAINER_REQUIRED=true
  else
    TUN_CONTAINER_REQUIRED=false
    if ! is_proxy_mode_enabled; then
      echo -e "${RED}No applications are enabled. Exiting..${NOCOLOUR}"
      rm -f $process_id_file
      exit 1
    fi
  fi

  # Perform all input validations up front, before any connection state is written.
  # PERFORM_VALIDATIONS controls whether proxies, multi-IP and VPN files are validated.
  # Defaults to true when unset; set PERFORM_VALIDATIONS=false in properties.conf to skip.
  if [[ "$PERFORM_VALIDATIONS" != false ]]; then
    # Validate proxies file when proxies are enabled
    if [[ "$USE_PROXIES" = true ]]; then
      if [ ! -f "$proxies_file" ]; then
        echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
        rm -f $process_id_file
        exit 1
      fi
      # Remove special character ^M and trim space from proxies file
      sed -i 's/\r//g' $proxies_file
      sed -i 's/^[ \t]*//;s/[ \t]*$//' $proxies_file
      validate_proxies
    fi

    # Validate multi IPs file when multi IP is enabled
    if [[ "$USE_MULTI_IP" = true ]]; then
      if [ ! -f "$multi_ip_file" ]; then
        echo -e "${RED}Multi IP file $multi_ip_file does not exist. Exiting..${NOCOLOUR}"
        rm -f $process_id_file
        exit 1
      fi
      # Remove special character ^M and trim space from multi ip file
      sed -i 's/\r//g' $multi_ip_file
      sed -i 's/^[ \t]*//;s/[ \t]*$//' $multi_ip_file
      validate_multi_ips
    fi

    # Validate VPNs file when VPNs are enabled
    if [[ "$USE_VPNS" = true ]]; then
      if [ ! -f "$vpns_file" ]; then
        echo -e "${RED}Vpns file $vpns_file does not exist. Exiting..${NOCOLOUR}"
        rm -f $process_id_file
        exit 1
      fi
      # Remove special character ^M and trim space from vpn file
      sed -i 's/\r//g' $vpns_file
      sed -i 's/^[ \t]*//;s/[ \t]*$//' $vpns_file
      validate_vpns
    fi
  else
    echo -e "${YELLOW}PERFORM_VALIDATIONS is set to false. Skipping validation of proxies, multi IPs and VPNs.${NOCOLOUR}"
  fi

  # Write Unique ID to file
  echo $UNIQUE_ID > $connection_state_file

  # Proxy mode apps work with both USE_PROXIES and USE_DIRECT_CONNECTION
  if [[ "$USE_PROXIES" = true || "$USE_VPNS" = true || "$USE_MULTI_IP" = true ]]; then
    STATUS=1
    if [ "$TUN_CONTAINER_REQUIRED" != true ]; then
      USE_DIRECT_CONNECTION=true
      echo -e "${YELLOW}Only proxy mode apps are enabled. Changing connection state to DIRECT CONNECTION. Proxy mode apps work with both USE_PROXIES and USE_DIRECT_CONNECTION..${NOCOLOUR}"
    fi
  fi

  # Use direct Connection
  if [ "$USE_DIRECT_CONNECTION" = true ]; then
     echo "DIRECT_CONNECTION_ENABLED" >> $connection_state_file
     STATUS=1
     echo -e "${GREEN}USE_DIRECT_CONNECTION is enabled, using direct internet connection..${NOCOLOUR}"
     start_containers
  fi

  # Use Vpns
  if [ "$USE_VPNS" = true ] && [ "$TUN_CONTAINER_REQUIRED" = true ]; then
    echo "VPN_ENABLED" >> $connection_state_file
    STATUS=1
    echo -e "${GREEN}USE_VPNS is enabled, using vpns..${NOCOLOUR}"
    if [ -z "${i}" ]; then
      i=0;
    fi
    while IFS= read -r line || [ -n "$line" ]; do
      if [[ "$line" =~ ^[^#].* ]]; then
        i=`expr $i + 1`
        start_containers "$i" "$line" "true"
      fi
    done < $vpns_file
  fi

  # Use Multi IPs
  if [ "$USE_MULTI_IP" = true ] && [ "$TUN_CONTAINER_REQUIRED" = true ]; then
    echo "MULTI_IP_ENABLED" >> $connection_state_file
    STATUS=1
    echo -e "${GREEN}USE_MULTI_IP is enabled, using multi ip..${NOCOLOUR}"
    if [ -z "${i}" ]; then
      i=0;
    fi
    while IFS= read -r line || [ -n "$line" ]; do
      if [[ "$line" =~ ^[^#].* ]]; then
        i=`expr $i + 1`
        start_containers "$i" "$line" "false"
      fi
    done < $multi_ip_file
  fi

  # Use Proxies
  if [ "$USE_PROXIES" = true ] && [ "$TUN_CONTAINER_REQUIRED" = true ]; then
    echo "PROXY_ENABLED" >> $connection_state_file
    STATUS=1
    echo -e "${GREEN}USE_PROXIES is enabled, using proxies..${NOCOLOUR}"
    if [ -z "${i}" ]; then
      i=0;
    fi
    while IFS= read -r line || [ -n "$line" ]; do
      if [[ "$line" =~ ^[^#].* ]]; then
        i=`expr $i + 1`
        start_containers "$i" "$line"
      fi
    done < $proxies_file
  fi

  if [[ $STATUS == 1 ]]; then
    # Generate device Ids
    generate_device_ids
  fi

  # Remove Process file
  rm -f $process_id_file

  if [[ $STATUS == 0 ]]; then
    # Remove connection state file
    rm $connection_state_file
    echo -e "${RED}No Network configuration is specified. Script will not start unless specified in properties.conf ..Exiting..${NOCOLOUR}"
    exit 1
  fi

  exit 0
fi

# Delete containers and networks
if [[ "$1" == "--delete" ]]; then
  echo -e "\n\nDeleting Containers and networks.."
  # Check if there is already a running process
  if [ -f "$process_id_file" ]; then
    PID=$(cat "$process_id_file")
    PROC_DIR=$(pwdx "$PID" 2>/dev/null | awk '{print $2}')
    if [ "$PROC_DIR" = "$PWD" ]; then
      echo "There is already a running process (PID $PID)."
      echo "Do you want to stop it and continue? (yes/no)"
      echo "You have 60 seconds to respond. The script will exit if there is no response within 60 seconds."
      # Prompt with 60-second timeout
      read -r -t 60 ANSWER
      if [ $? -ne 0 ]; then
        echo "No response within 60 seconds. Exiting."
        exit 1
      fi
      case "$ANSWER" in
        yes|y|Y)
          echo "Stopping process $PID..."
          kill "$PID" 2>/dev/null
          sleep 2
          rm -f "$process_id_file"
          echo "Process stopped. Continuing..."
          ;;
        no|n|N)
          echo "Operation cancelled."
          exit 1
          ;;
        *)
          echo "Invalid response. Exiting."
          exit 1
          ;;
      esac
    fi
  fi

  # Delete containers by container names
  if [ -f "$container_names_file" ]; then
    for i in `cat $container_names_file`; do
      sudo docker rm -f $i
    done
    # Delete the container file
    rm $container_names_file
  fi

  # Delete networks
  if [ -f "$networks_file" ]; then
    failed_networks=()
    networks_with_endpoints=()
    force_remove=0
    # First pass — attempt clean removal, collect networks with active endpoints
    while IFS= read -r network; do
      [ -z "$network" ] && continue
      if sudo docker network rm "$network" 2>/dev/null; then
        echo -e "${GREEN}Network $network removed successfully.${NOCOLOUR}"
      else
        endpoints=$(sudo docker network inspect "$network" --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null | tr ' ' '\n' | grep -v '^$')
        if [ -n "$endpoints" ]; then
          networks_with_endpoints+=("$network")
        else
          rm_err=$(sudo docker network rm "$network" 2>&1)
          if echo "$rm_err" | grep -q "No such network"; then
            echo -e "${YELLOW}Network $network no longer exists, skipping.${NOCOLOUR}"
          else
            echo -e "${RED}Failed to remove network $network: $rm_err${NOCOLOUR}"
            failed_networks+=("$network")
          fi
        fi
      fi
    done < "$networks_file"
    # If any networks have active endpoints, prompt once
    if [ ${#networks_with_endpoints[@]} -gt 0 ]; then
      echo -e "${YELLOW}The following networks could not be deleted as containers are still attached:${NOCOLOUR}"
      for network in "${networks_with_endpoints[@]}"; do
        echo -e "${YELLOW}  Network: $network${NOCOLOUR}"
        sudo docker network inspect "$network" --format '{{range .Containers}}    - {{.Name}}{{println}}{{end}}' 2>/dev/null
      done
      echo -e "${YELLOW}Do you want to force remove all attached containers and delete these networks? (yes/no)${NOCOLOUR}"
      echo -e "${YELLOW}You have 60 seconds to respond. If there is no response within 60 seconds, the script will continue and skip these networks.${NOCOLOUR}"
      read -r -t 60 choice </dev/tty
      if [ $? -ne 0 ]; then
        echo -e "${RED}No response within 60 seconds. Continuing and skipping all affected networks.${NOCOLOUR}"
        failed_networks+=("${networks_with_endpoints[@]}")
      else
        case "$choice" in
          yes|y|Y)
            force_remove=1
            ;;
          no|n|N)
            echo -e "${YELLOW}Skipping all affected networks.${NOCOLOUR}"
            failed_networks+=("${networks_with_endpoints[@]}")
            ;;
          *)
            echo -e "${RED}Invalid response. Skipping all affected networks.${NOCOLOUR}"
            failed_networks+=("${networks_with_endpoints[@]}")
            ;;
        esac
      fi
    fi
    # Second pass — force remove if user agreed
    if [ "$force_remove" -eq 1 ]; then
      for network in "${networks_with_endpoints[@]}"; do
        endpoints=$(sudo docker network inspect "$network" --format '{{range .Containers}}{{.Name}} {{end}}' 2>/dev/null | tr ' ' '\n' | grep -v '^$')
        force_failed=0
        for container in $endpoints; do
          echo -e "${YELLOW}Removing container: $container${NOCOLOUR}"
          if ! sudo docker rm -f "$container" >/dev/null 2>&1; then
            echo -e "${YELLOW}Could not remove $container, disconnecting instead..${NOCOLOUR}"
            if ! sudo docker network disconnect -f "$network" "$container" >/dev/null 2>&1; then
              echo -e "${RED}Failed to disconnect $container from $network.${NOCOLOUR}"
              force_failed=1
            fi
          fi
        done
        if [ "$force_failed" -eq 0 ]; then
          if sudo docker network rm "$network" 2>/dev/null; then
            echo -e "${GREEN}Network $network removed successfully.${NOCOLOUR}"
          else
            echo -e "${RED}Failed to remove network $network even after disconnecting containers.${NOCOLOUR}"
            failed_networks+=("$network")
          fi
        else
          echo -e "${RED}Could not fully clear endpoints. Skipping removal of network $network.${NOCOLOUR}"
          failed_networks+=("$network")
        fi
      done
    fi
    # Report failures
    if [ ${#failed_networks[@]} -gt 0 ]; then
      echo -e "${RED}The following networks could not be removed:${NOCOLOUR}"
      for n in "${failed_networks[@]}"; do
        echo -e "${RED}  - $n${NOCOLOUR}"
      done
      exit 1
    fi
    rm "$networks_file"
    echo -e "${GREEN}All networks removed successfully.${NOCOLOUR}"
  fi

  # Delete IP tables
  if [ -f "$subnets_file" ]; then
    while IFS= read -r line || [ -n "$line" ]; do
      if [[ "$line" =~ ^[^#].* ]]; then
        subnet=`echo $line | awk '{print $1}'`
        ip=`echo $line | awk '{print $2}'`
        sudo iptables -t nat -D POSTROUTING -s $subnet -j SNAT --to-source $ip
      fi
    done < $subnets_file
  fi

  # Delete files
  for file in "${files_to_be_removed[@]}"; do
    if [ -f "$file" ]; then
      rm $file
    fi
  done

  # Delete files for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c 'for file in "$@"; do if [ -f "/output/$file" ]; then rm "/output/$file"; fi; done' sh "${files_to_be_removed[@]}"

  # Delete folders
  folders_to_be_removed+=("${files_to_be_removed[@]}")
  for folder in "${folders_to_be_removed[@]}"; do
    if [ -d "$folder" ]; then
      rm -Rf $folder;
    fi
  done

  # Delete folders for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c 'for folder in "$@"; do if [ -d "/output/$folder" ]; then rm -rf "/output/$folder"; fi; done' sh "${folders_to_be_removed[@]}"

  # Delete stale containers using deleted parent network (network_mode: container:<parent> where parent no longer exists)
  echo -e "${YELLOW}Checking for stale containers...${NOCOLOUR}"
  declare -A existing
  declare -A container_data  # cid -> "name status netmode image"
  stale_cids=()
  # Single docker inspect call — add --type container to skip images/networks
  while read -r cid cname status netmode image; do
    cname="${cname#/}"
    existing["$cid"]=1
    existing["$cname"]=1
    container_data["$cid"]="$cname $status $netmode $image"
  done < <(sudo docker inspect --type container $(sudo docker ps -aq) --format '{{.Id}} {{.Name}} {{.State.Status}} {{.HostConfig.NetworkMode}} {{.Config.Image}}' 2>/dev/null)

  # Single pass — identify stale containers first, no deletion yet
  for cid in "${!container_data[@]}"; do
    read -r cname status netmode image <<< "${container_data[$cid]}"
    # Only process containers with network mode referencing another container
    [[ "$netmode" != container:* ]] && continue
    parent="${netmode#container:}"
    if [[ -z "${existing[$parent]}" ]]; then
      stale_cids+=("$cid")
    fi
  done

  if [ ${#stale_cids[@]} -eq 0 ]; then
    echo -e "${GREEN}No stale containers found.${NOCOLOUR}"
  else
    echo -e "${YELLOW}The following stale containers were found (parent network container no longer exists):${NOCOLOUR}"
    for cid in "${stale_cids[@]}"; do
      read -r cname status netmode image <<< "${container_data[$cid]}"
      echo -e "${YELLOW}  Name:${NOCOLOUR} $cname (${status})"
      echo -e "${YELLOW}  Network Mode:${NOCOLOUR} $netmode"
      echo -e "${YELLOW}  Image:${NOCOLOUR} $image"
    done
    echo -e "${YELLOW}Do you want to delete these stale containers? (yes/no)${NOCOLOUR}"
    echo -e "${YELLOW}You have 60 seconds to respond. If there is no response within 60 seconds, the script will continue and skip stale container deletion.${NOCOLOUR}"
    read -r -t 60 CHOICE </dev/tty
    if [ $? -ne 0 ]; then
      echo -e "${RED}No response within 60 seconds. Continuing and skipping stale container deletion.${NOCOLOUR}"
    else
      case "$CHOICE" in
        yes|y|Y)
          echo -e "${YELLOW}Deleting stale containers. This may take a few minutes...${NOCOLOUR}"
          for cid in "${stale_cids[@]}"; do
            read -r cname status netmode image <<< "${container_data[$cid]}"
            echo -e "${YELLOW}Removing stale container:${NOCOLOUR} $cname ($status)"
            sudo docker rm -f "$cname"
          done
          echo -e "${GREEN}Stale container deletion completed successfully.${NOCOLOUR}"
          ;;
        no|n|N)
          echo -e "${YELLOW}Skipping stale container deletion.${NOCOLOUR}"
          ;;
        *)
          echo -e "${RED}Invalid response. Skipping stale container deletion.${NOCOLOUR}"
          ;;
      esac
    fi
  fi
  exit 0
fi

# Stop containers
if [[ "$1" == "--stop" ]]; then
  echo -e "\n\nStopping Containers.."

  # Stop containers by container names
  if [ -f "$container_names_file" ]; then
    for i in `cat $container_names_file`; do
      # Check if container exists
      if sudo docker inspect $i >/dev/null 2>&1; then
        # Stop container
        sudo docker stop $i
      else
        echo "Container $i does not exist"
      fi
    done
  fi
  exit 0
fi

# Restart containers
if [[ "$1" == "--restart" ]]; then
  echo -e "\n\nRestarting Containers.."

  # Restart containers by container names
  if [ -f "$container_names_file" ]; then
    for i in `cat $container_names_file`; do
      # Check if container exists
      if sudo docker inspect $i >/dev/null 2>&1; then
        # Restart container
        sudo docker restart $i
      else
        echo "Container $i does not exist"
      fi
    done
  fi
  exit 0
fi

# Delete backup files and folders
if [[ "$1" == "--deleteBackup" ]]; then
  echo -e "\n\nDeleting backup folders and files.."

  # Check if previous files exist
  for file in "${files_to_be_removed[@]}"; do
    if [ -f "$file" ]; then
      echo -e "${RED}File $file still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  # Check if previous folders exist
  for folder in "${folders_to_be_removed[@]}"; do
    if [ -d "$folder" ]; then
      echo -e "${RED}Folder $folder still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  # Delete backup files
  for file in "${back_up_files[@]}"; do
    if [ -f "$file" ]; then
      rm $file
    fi
  done

  # Delete backup files for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c 'for file in "$@"; do if [ -f "/output/$file" ]; then rm "/output/$file"; fi; done' sh "${back_up_files[@]}"

  # Delete backup folders
  back_up_folders+=("${back_up_files[@]}")
  for folder in "${back_up_folders[@]}"; do
    if [ -d "$folder" ]; then
      rm -Rf $folder;
    fi
  done

  # Delete backup folders for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source=$PWD,target=/output docker:cli sh -c 'for folder in "$@"; do if [ -d "/output/$folder" ]; then rm -rf "/output/$folder"; fi; done' sh "${back_up_folders[@]}"
  exit 0
fi

echo -e "Valid options are: ${RED}--start${NOCOLOUR}, ${RED}--startOnly${NOCOLOUR}, ${RED}--delete${NOCOLOUR}, ${RED}--deleteBackup${NOCOLOUR}, ${RED}--stop${NOCOLOUR}, ${RED}--restart${NOCOLOUR}"
