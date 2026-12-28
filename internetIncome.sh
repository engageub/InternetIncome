#!/bin/bash

##################################################################################
# Author: engageub                                                               #
# Description: This script lets you earn passive income by sharing your internet #
# connection. It also supports multiple proxies with multiple accounts.          #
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
ORANGE="\033[38;5;130m"
NOCOLOUR="\033[0m"

# File names
properties_file="properties.conf"
banner_file="banner.jpg"
proxies_file="proxies.txt"
container_names_file="containernames.txt"
earnapp_file="earnapp.txt"
earnapp_data_folder="earnappdata"
antgain_file="antgain.txt"
proxyrack_file="proxyrack.txt"
networks_file="networks.txt"
mysterium_file="mysterium.txt"
mysterium_data_folder="mysterium-data"
ebesucher_file="ebesucher.txt"
adnade_file="adnade.txt"
adnade_data_folder="adnadedata"
adnade_containers_file="adnadecontainers.txt"
firefox_containers_file="firefoxcontainers.txt"
chrome_containers_file="chromecontainers.txt"
bitping_data_folder="bitping-data"
netyield_data_folder="netyield-data"
urnetwork_data_folder="urnetwork-data"
firefox_data_folder="firefoxdata"
firefox_profile_data="firefoxprofiledata"
firefox_profile_zipfile="firefoxprofiledata.zip"
chrome_data_folder="chromedata"
chrome_profile_data="chromeprofiledata"
chrome_profile_zipfile="chromeprofiledata.zip"
restart_file="restart.sh"
dns_resolver_file="resolv.conf"
earn_fm_config_file="earnfm_config.json"
traffmonetizer_data_folder="traffmonetizerdata"
network3_data_folder="network3-data"
titan_data_folder="titan-data"
idlepay_data_folder="idlepay-data"
ur_proxies_file="ur_proxies.txt"
ur_data_proxies_file="$urnetwork_data_folder/data-proxy/.urnetwork/proxy"
idlepay_proxies_file="idlepay_proxies.txt"
process_id_file="process.pid"
required_files=($banner_file $properties_file $firefox_profile_zipfile $restart_file $chrome_profile_zipfile)
files_to_be_removed=($earn_fm_config_file $dns_resolver_file $container_names_file $networks_file $mysterium_file $ebesucher_file $adnade_file $adnade_containers_file $firefox_containers_file $chrome_containers_file $ur_proxies_file $ur_data_proxies_file $idlepay_proxies_file $process_id_file)
folders_to_be_removed=($adnade_data_folder $firefox_data_folder $firefox_profile_data $earnapp_data_folder $chrome_data_folder $chrome_profile_data)
back_up_folders=($titan_data_folder $network3_data_folder $bitping_data_folder $urnetwork_data_folder $traffmonetizer_data_folder $netyield_data_folder $mysterium_data_folder $idlepay_data_folder)
back_up_files=($antgain_file $earnapp_file $proxyrack_file)
container_pulled=false
docker_in_docker_detected=false

# Honeygain device limit
HONEYGAIN_DEVICE_LIMIT=10
honeygain_count=0

# Images already checked for existing direct-connection containers in this run (asked only once per image)
declare -A checked_images

# Mysterium and ebesucher first port
mysterium_first_port=2000
ebesucher_first_port=3000
adnade_first_port=4000

#Unique Id
UNIQUE_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'a-f0-9' | dd bs=1 count=32 2>/dev/null`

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

# Check for open ports
check_open_ports() {
  local first_port=$1
  local num_ports=$2
  port_range=$(seq $first_port $((first_port+num_ports-1)))
  open_ports=0

  for port in $port_range; do
    nc -z localhost $port > /dev/null 2>&1
    if [ $? -eq 0 ]; then
      open_ports=$((open_ports+1))
    fi
  done

  while [ $open_ports -gt 0 ]; do
    first_port=$((first_port+num_ports))
    port_range=$(seq $first_port $((first_port+num_ports-1)))
    open_ports=0
    for port in $port_range; do
      nc -z localhost $port > /dev/null 2>&1
      if [ $? -eq 0 ]; then
        open_ports=$((open_ports+1))
      fi
    done
  done

  echo $first_port
}

# Check if a container with name already exists
# Usage: check_container_exists <container_name> [image]
# If image is given AND NETWORK_TUN is empty (the new container has no
# --network flag and runs on Docker's default bridge), any running container
# on the default bridge network using that image is listed and deleted only
# after confirmation. If NETWORK_TUN is set (--network=container:tun...), the
# direct-connection scan is skipped because the new container is not a
# direct-connection container. Containers started by the current run are
# ignored. Without image, only the name check is done.
check_container_exists() {
  local container_name="$1"
  local image="$2"

  # Enable Watchtower auto-update only for containers whose image uses the ':latest' tag.
  # Containers started without an image (tun, helper containers) and Watchtower itself are skipped.
  WATCH_TOWER_LABEL=""
  # The architecture specific tags (arm64v8, arm32v7) are included along with ':latest'.
  if [[ "$AUTO_UPDATE_CONTAINERS" == true && ( "$image" == *":latest"* || "$image" == *":arm64v8"* || "$image" == *":arm32v7"* ) ]]; then
    WATCH_TOWER_LABEL="--label=com.centurylinklabs.watchtower.scope=$UNIQUE_ID"
  fi
  # Validate input
  if [ -z "$container_name" ]; then
    echo -e "${RED}Error: container_name is required. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Check if container exists
  if sudo docker inspect --type container $container_name >/dev/null 2>&1; then
    echo -e "${RED}A container with name $container_name already exists. Exiting..${NOCOLOUR}"
    exit 1
  fi
  # Collect all existing direct-connection (bridge) containers of the image,
  # but only when the new container has no --network flag (NETWORK_TUN is empty).
  if [[ -z "$NETWORK_TUN" ]] && [ -n "$image" ] && [[ -z "${checked_images[$image]}" ]]; then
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
      local choice=""
      read -r -t 60 choice </dev/tty
      if [ $? -ne 0 ]; then
        echo -e "${RED}No response within 60 seconds. Skipping container deletion.${NOCOLOUR}"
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
      exit 1
    fi
  done < "$proxies_file"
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
  [[ $UR_AUTH_TOKEN && "$UR_NETWORK_PROXY_MODE" = true ]] && return 0
  [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" = true ]] && return 0
  return 1
}

# Check if tun container is required
is_tun_required() {
  [[ "$MYSTERIUM" = true ]] && return 0
  [[ $EBESUCHER_USERNAME ]] && return 0
  [[ $ADNADE_USERNAME ]] && return 0
  [[ $BITPING_EMAIL && $BITPING_PASSWORD ]] && return 0
  [[ $REPOCKET_API ]] && return 0
  [[ $TRAFFMONETIZER_TOKEN ]] && return 0
  [[ $UR_AUTH_TOKEN && "$UR_NETWORK_PROXY_MODE" != true ]] && return 0
  [[ $IDLEPAY_KEY && "$IDLEPAY_PROXY_MODE" != true ]] && return 0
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
  [[ $WIZARD_GAIN_EMAIL ]] && return 0
  [[ $PACKETSHARE_EMAIL && $PACKETSHARE_PASSWORD ]] && return 0
  [[ $PACKETSTREAM_CID ]] && return 0
  [[ $PROXYLITE_USER_ID ]] && return 0
  [[ "$EARNAPP" = true ]] && return 0
  return 1
}

# Start all containers
start_containers() {

  local i=$1
  local proxy=$2
  local DNS_VOLUME="--mount type=bind,source=$PWD/$dns_resolver_file,target=/etc/resolv.conf,readonly"
  local TUN_DNS_VOLUME

  if [ "$container_pulled" = false ]; then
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

  if [[ $i && $proxy ]]; then
    NETWORK_TUN="--network=container:tun$UNIQUE_ID$i"

    if [ "$MYSTERIUM" = true ] && [ "$CLOSE_ALL_PORTS" != true ]; then
      mysterium_first_port=$(check_open_ports $mysterium_first_port 1)
      if ! expr "$mysterium_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $mysterium_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Mysterium node. Resolve or disable Mysterium to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      mysterium_port="-p $mysterium_first_port:4449 "
    fi

    if [[ $EBESUCHER_USERNAME ]] && [ "$CLOSE_ALL_PORTS" != true ]; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port 1)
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
      adnade_first_port=$(check_open_ports $adnade_first_port 1)
      if ! expr "$adnade_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $adnade_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Adnade. Resolve or disable Adnade to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      adnade_port="-p $adnade_first_port:5900 "
    fi

    combined_ports=$mysterium_port$ebesucher_port$adnade_port
    echo -e "${YELLOW}Starting Proxy container..${NOCOLOUR}"

    if is_hostname_enabled; then
      HOST_NAME="--hostname $DEVICE_NAME$i"
    fi

    # Starting tun containers
    if [ "$container_pulled" = false ]; then
      if [ "$USE_SOCKS5_DNS" = true ]; then
        sudo docker pull ghcr.io/heiher/hev-socks5-tunnel:2.21.0
      elif [ "$USE_DNS_OVER_HTTPS" = true ]; then
        sudo docker pull ghcr.io/tun2proxy/tun2proxy:v0.8.10
      elif [[ "$proxy" =~ ^(http|https|socks4|socks5):// ]]; then
        sudo docker pull ghcr.io/tun2proxy/tun2proxy:v0.8.10
      else
        sudo docker pull xjasonlyu/tun2socks:v2.7.0
      fi
    fi
    if [ "$USE_SOCKS5_DNS" = true ]; then
      TUN_DNS_VOLUME="$DNS_VOLUME"
    elif [ "$USE_DNS_OVER_HTTPS" = true ]; then
      DNS_OPTION="--dns over-tcp"
    else
      TUN_DNS_VOLUME="$DNS_VOLUME"
      DNS_OPTION="--dns virtual"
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
      check_container_exists tun$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run --name tun$UNIQUE_ID$i $HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME --restart=always -e LOG_LEVEL=$TUN_LOG_PARAM --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --cap-add=NET_ADMIN $combined_ports -e SOCKS5_ADDR="$SOCKS_ADDR" -e SOCKS5_PORT="$SOCKS_PORT" -e SOCKS5_USERNAME="$SOCKS_USER" -e SOCKS5_PASSWORD="$SOCKS_PASS" -e ICMP='reply' -d --no-healthcheck ghcr.io/heiher/hev-socks5-tunnel:2.21.0); then
        echo -e "${GREEN}Container tun$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for proxy. Exiting..${NOCOLOUR}"
        exit 1
      fi
    elif [[ "$USE_DNS_OVER_HTTPS" == "true" && "$proxy" =~ ^(http|https|socks4|socks5):// ]]; then
      if [[ "$ENABLE_LOGS" != true ]]; then
        TUN_LOG_PARAM="off"
      else
        TUN_LOG_PARAM="trace"
      fi
      check_container_exists tun$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run --name tun$UNIQUE_ID$i $HOST_NAME $LOGS_PARAM --restart=always --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --cap-add=NET_ADMIN $combined_ports -d ghcr.io/tun2proxy/tun2proxy:v0.8.10 $DNS_OPTION --proxy $proxy --verbosity $TUN_LOG_PARAM); then
        echo -e "${GREEN}Container tun$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for proxy. Exiting..${NOCOLOUR}"
        exit 1
      fi
    elif [[ "$proxy" =~ ^(http|https|socks4|socks5):// ]]; then
      if [[ "$ENABLE_LOGS" != true ]]; then
        TUN_LOG_PARAM="off"
      else
        TUN_LOG_PARAM="trace"
      fi
      check_container_exists tun$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run --name tun$UNIQUE_ID$i $HOST_NAME $LOGS_PARAM --restart=always --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --cap-add=NET_ADMIN $combined_ports -d ghcr.io/tun2proxy/tun2proxy:v0.8.10 $DNS_OPTION --proxy $proxy --verbosity $TUN_LOG_PARAM); then
        echo -e "${GREEN}Container tun$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for proxy. Exiting..${NOCOLOUR}"
        exit 1
      fi
    else
      check_container_exists tun$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run --name tun$UNIQUE_ID$i $HOST_NAME $LOGS_PARAM $TUN_DNS_VOLUME --restart=always -e LOGLEVEL=$TUN_LOG_PARAM -e PROXY=$proxy --mount type=bind,source=/dev/net/tun,target=/dev/net/tun --sysctl net.ipv6.conf.all.disable_ipv6=1 --sysctl net.ipv6.conf.default.disable_ipv6=1 --cap-add=NET_ADMIN $combined_ports -d xjasonlyu/tun2socks:v2.7.0); then
        echo -e "${GREEN}Container tun$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for proxy. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
    sleep 1
  fi

  # Starting Mysterium container
  if [[ "$MYSTERIUM" = true ]]; then
    echo -e "${YELLOW}Starting Mysterium container..${NOCOLOUR}"
    echo -e "${GREEN}Copy the following node url and paste in your browser${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $mysterium_file in the same folder${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull mysteriumnetwork/myst:latest
    fi
    if [[ ! $proxy && "$CLOSE_ALL_PORTS" != true ]]; then
      mysterium_first_port=$(check_open_ports $mysterium_first_port 1)
      if ! expr "$mysterium_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $mysterium_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Mysterium node. Resolve or disable Mysterium to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      myst_port="-p $mysterium_first_port:4449"
    fi
    mkdir -p $PWD/$mysterium_data_folder/node$i
    sudo chmod -R 777 $PWD/$mysterium_data_folder/node$i
    check_container_exists myst$UNIQUE_ID$i mysteriumnetwork/myst:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name myst$UNIQUE_ID$i --sysctl net.ipv4.conf.all.route_localnet=1 --cap-add=NET_ADMIN $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --mount type=bind,source=$PWD/$mysterium_data_folder/node$i,target=/var/lib/mysterium-node --restart unless-stopped $myst_port mysteriumnetwork/myst:latest service --agreed-terms-and-conditions); then
      echo -e "${GREEN}Container myst$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      if [ "$CLOSE_ALL_PORTS" != true ]; then
        echo "http://127.0.0.1:$mysterium_first_port" |tee -a $mysterium_file
        mysterium_first_port=`expr $mysterium_first_port + 1`
      fi
      if [ "$CLOSE_ALL_PORTS" != true ]; then
        sudo docker exec myst$UNIQUE_ID$i sh -c "iptables -t nat -A PREROUTING -p tcp --dport 4449 -j DNAT --to-destination 127.0.0.1:4449;iptables -A FORWARD -p tcp -d 127.0.0.1 --dport 4449 -j ACCEPT"
      fi
    else
      echo -e "${RED}Failed to start container for Mysterium. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Mysterium Node is not enabled. Ignoring Mysterium..${NOCOLOUR}"
    fi
  fi

  # Starting Ebesucher Chrome container
  if [[ $EBESUCHER_USERNAME && "$EBESUCHER_USE_CHROME" = true ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Please use custom chrome or custom firefox in test branch and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    if [ "$container_pulled" = false ]; then
      sudo docker pull lscr.io/linuxserver/chromium:latest

      # Exit, if chrome profile zip file is missing
      if [ ! -f "$PWD/$chrome_profile_zipfile" ];then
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
      check_container_exists dind$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run -d --name dind$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/chrome --network none docker:cli /bin/sh -c 'cd /chrome && chmod +x /chrome/restart.sh && while true; do sleep 3600; /chrome/restart.sh --restartChrome; done'); then
        echo -e "${GREEN}Container dind$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for ebesucher chrome restart. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi

    # Create folder and copy files
    mkdir -p $PWD/$chrome_data_folder/data$i
    sudo chown -R 911:911 $PWD/$chrome_profile_data
    sudo cp -r $PWD/$chrome_profile_data $PWD/$chrome_data_folder/data$i
    sudo chown -R 911:911 $PWD/$chrome_data_folder/data$i

    if [[ ! $proxy && "$CLOSE_ALL_PORTS" != true ]]; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port 1)
      if ! expr "$ebesucher_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $ebesucher_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Ebesucher. Resolve or disable Ebesucher to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      eb_port="-p $ebesucher_first_port:3000 "
    fi
    check_container_exists ebesucher$UNIQUE_ID$i lscr.io/linuxserver/chromium:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name ebesucher$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN --security-opt seccomp=unconfined -e TZ=Etc/UTC -e CHROME_CLI="https://www.ebesucher.com/surfbar/$EBESUCHER_USERNAME" -e CUSTOM_USER="$BROWSER_USERNAME" -e PASSWORD="$BROWSER_PASSWORD" --mount type=bind,source=$PWD/$chrome_data_folder/data$i/$chrome_profile_data,target=/config --shm-size="1gb" $eb_port lscr.io/linuxserver/chromium:latest); then
      echo -e "${GREEN}Container ebesucher$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      echo "ebesucher$UNIQUE_ID$i" | tee -a $chrome_containers_file
      if [ "$CLOSE_ALL_PORTS" != true ]; then
        echo "http://127.0.0.1:$ebesucher_first_port" |tee -a $ebesucher_file
        ebesucher_first_port=`expr $ebesucher_first_port + 1`
      fi
    else
      echo -e "${RED}Failed to start container for Ebesucher. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Ebesucher username for chrome is not configured. Ignoring Ebesucher..${NOCOLOUR}"
    fi
  fi

  # Starting Ebesucher container
  if [[ $EBESUCHER_USERNAME && "$EBESUCHER_USE_CHROME" != true ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Please use custom chrome or custom firefox in test branch and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    echo -e "${YELLOW}Starting Ebesucher container..${NOCOLOUR}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $ebesucher_file in the same folder${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull jlesage/firefox:latest

      # Exit, if firefox profile zip file is missing
      if [ ! -f "$PWD/$firefox_profile_zipfile" ];then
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

      check_container_exists dind$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run -d --name dind$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME --restart=always --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/firefox --network none docker:cli /bin/sh -c 'cd /firefox && chmod +x /firefox/restart.sh && while true; do sleep 3600; /firefox/restart.sh --restartFirefox; done'); then
        echo -e "${GREEN}Container dind$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for ebesucher firefox restart. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi

    # Create folder and copy files
    mkdir -p $PWD/$firefox_data_folder/data$i
    sudo chmod -R 777 $PWD/$firefox_profile_data
    cp -r $PWD/$firefox_profile_data/* $PWD/$firefox_data_folder/data$i/
    sudo chmod -R 777 $PWD/$firefox_data_folder/data$i
    if [[ ! $proxy && "$CLOSE_ALL_PORTS" != true ]]; then
      ebesucher_first_port=$(check_open_ports $ebesucher_first_port 1)
      if ! expr "$ebesucher_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $ebesucher_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Ebesucher. Resolve or disable Ebesucher to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      eb_port="-p $ebesucher_first_port:5800"
    fi
    check_container_exists ebesucher$UNIQUE_ID$i jlesage/firefox:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name ebesucher$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart=always -e FF_OPEN_URL="https://www.ebesucher.com/surfbar/$EBESUCHER_USERNAME" -e VNC_LISTENING_PORT=-1 -e VNC_PASSWORD="$BROWSER_PASSWORD" --mount type=bind,source=$PWD/$firefox_data_folder/data$i,target=/config $eb_port jlesage/firefox:latest); then
      echo -e "${GREEN}Container ebesucher$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      echo "ebesucher$UNIQUE_ID$i" | tee -a $firefox_containers_file
      if [ "$CLOSE_ALL_PORTS" != true ]; then
        echo "http://127.0.0.1:$ebesucher_first_port" |tee -a $ebesucher_file
        ebesucher_first_port=`expr $ebesucher_first_port + 1`
      fi
    else
      echo -e "${RED}Failed to start container for Ebesucher. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Ebesucher username is not configured. Ignoring Ebesucher..${NOCOLOUR}"
    fi
  fi

  # Starting Adnade container
  if [[ $ADNADE_USERNAME ]]; then
    if [ "$docker_in_docker_detected" = true ]; then
      echo -e "${RED}Adnade and Ebesucher are not supported now in Docker-in-Docker. Please use custom chrome or custom firefox in test branch and login manually. Exiting..${NOCOLOUR}";
      exit 1
    fi
    echo -e "${YELLOW}Starting Adnade container..${NOCOLOUR}"
    echo -e "${GREEN}Copy the following node url and paste in your browser if required..${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $adnade_file in the same folder${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull jlesage/firefox:latest

      # Exit, if firefox profile zip file is missing
      if [ ! -f "$PWD/$firefox_profile_zipfile" ];then
        echo -e "${RED}Firefox profile file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi

      # Unzip the file
      unzip -o $firefox_profile_zipfile

      # Exit, if firefox profile data is missing
      if [ ! -d "$PWD/$firefox_profile_data" ];then
        echo -e "${RED}Firefox profile Data folder does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi
      check_container_exists adnadedind$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run -d --name adnadedind$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME --restart=always --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/firefox --network none docker:cli /bin/sh -c 'cd /firefox && chmod +x /firefox/restart.sh && while true; do sleep 7200; /firefox/restart.sh --restartAdnade; done'); then
        echo -e "${GREEN}Container adnadedind$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for adnade firefox restart. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi

    # Create folder and copy files
    mkdir -p $PWD/$adnade_data_folder/data$i
    sudo chmod -R 777 $PWD/$firefox_profile_data
    cp -r $PWD/$firefox_profile_data/* $PWD/$adnade_data_folder/data$i/
    sudo chmod -R 777 $PWD/$adnade_data_folder/data$i
    if [[ ! $proxy && "$CLOSE_ALL_PORTS" != true ]]; then
      adnade_first_port=$(check_open_ports $adnade_first_port 1)
      if ! expr "$adnade_first_port" : '[[:digit:]]*$' >/dev/null; then
         echo -e "${RED}Problem assigning port $adnade_first_port ..${NOCOLOUR}"
         echo -e "${RED}Failed to start Adnade. Resolve or disable Adnade to continue. Exiting..${NOCOLOUR}"
         exit 1
      fi
      ad_port="-p $adnade_first_port:5900"
    fi
    check_container_exists adnade$UNIQUE_ID$i jlesage/firefox:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name adnade$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart=always -e FF_OPEN_URL="https://adnade.net/view.php?user=$ADNADE_USERNAME&multi=4" -e VNC_LISTENING_PORT=-1 -e WEB_LISTENING_PORT=5900 -e VNC_PASSWORD="$BROWSER_PASSWORD" --mount type=bind,source=$PWD/$adnade_data_folder/data$i,target=/config $ad_port jlesage/firefox:latest); then
      echo -e "${GREEN}Container adnade$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      echo "adnade$UNIQUE_ID$i" | tee -a $adnade_containers_file
      if [ "$CLOSE_ALL_PORTS" != true ]; then
        echo "http://127.0.0.1:$adnade_first_port" |tee -a $adnade_file
        adnade_first_port=`expr $adnade_first_port + 1`
      fi
    else
      echo -e "${RED}Failed to start container for Adnade. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Adnade username is not configured. Ignoring Adnade..${NOCOLOUR}"
    fi
  fi

  # Starting BitPing container
  if [[ $BITPING_EMAIL && $BITPING_PASSWORD ]]; then
    echo -e "${YELLOW}Starting Bitping container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull bitping/bitpingd:latest
    fi
    # Create bitping folder
    mkdir -p $PWD/$bitping_data_folder/data$i/.bitpingd
    sudo chmod -R 777 $PWD/$bitping_data_folder/data$i/.bitpingd
    check_container_exists bitping$UNIQUE_ID$i bitping/bitpingd:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name bitping$UNIQUE_ID$i --restart=always $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --mount type=bind,source=$PWD/$bitping_data_folder/data$i/.bitpingd,target=/root/.bitpingd -e BITPING_EMAIL=$BITPING_EMAIL -e BITPING_PASSWORD=$BITPING_PASSWORD bitping/bitpingd:latest); then
      echo -e "${GREEN}Container bitping$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for BitPing. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}BitPing Node is not enabled. Ignoring BitPing..${NOCOLOUR}"
    fi
  fi

  # Starting Repocket container
  if [[ $REPOCKET_API ]]; then
    echo -e "${YELLOW}Starting Repocket container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull repocket/repocket:latest
    fi

    check_container_exists repocket$UNIQUE_ID$i repocket/repocket:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name repocket$UNIQUE_ID$i --restart=always $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME -e RP_API_KEY=$REPOCKET_API repocket/repocket:latest); then
      echo -e "${GREEN}Container repocket$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Repocket. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Repocket API is not configured. Ignoring Repocket..${NOCOLOUR}"
    fi
  fi

  # Starting Earn FM container
  if [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" != true ]]; then
    echo -e "${YELLOW}Starting EarnFM container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull earnfm/earnfm-client:latest
    fi
    check_container_exists earnfm$UNIQUE_ID$i earnfm/earnfm-client:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name earnfm$UNIQUE_ID$i --restart=always $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME -e EARNFM_TOKEN=$EARN_FM_API earnfm/earnfm-client:latest); then
      echo -e "${GREEN}Container earnfm$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for EarnFM. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}EarnFM Api is not configured. Ignoring EarnFM..${NOCOLOUR}"
    fi
  fi

  # Starting Earn FM Fleetshare container
  if [[ $EARN_FM_API && "$USE_EARN_FM_FLEETSHARE" = true ]]; then
    if [ "$container_pulled" = false ]; then
      echo -e "${YELLOW}Starting EarnFM Fleetshare container..${NOCOLOUR}"
      sudo docker pull earnfm/fleetshare:latest
      if [ -f "$proxies_file" ]; then
        SOCKS_PROXIES=()
        while IFS= read -r line; do
          # Skip empty lines
          [[ -z "$line" ]] && continue
          if [[ "$line" == socks5://* ]]; then
            # Remove socks5:// prefix for config format
            proxy="${line#socks5://}"
            SOCKS_PROXIES+=("\"$proxy\"")
          fi
        done < "$proxies_file"
        if [[ ${#SOCKS_PROXIES[@]} -eq 0 ]]; then
          echo -e "${RED}Proxies file $proxies_file does not have socks5 proxies. Exiting..${NOCOLOUR}"
          exit 1
        fi
      	cat > "$earn_fm_config_file" <<-EOF
	{
	  "apiKey": "$EARN_FM_API",
	  "devices": {
	    "subnets": [],
	    "socksProxies": [$(IFS=,; echo "${SOCKS_PROXIES[*]}")]
	  },
	  "debug": false
	}
	EOF
        if [ ! -f "$earn_fm_config_file" ]; then
          echo -e "${RED}Config file could not be generated for EarnFM Fleetshare. Exiting..${NOCOLOUR}"
          exit 1
        fi
        check_container_exists earnfm$UNIQUE_ID$i earnfm/fleetshare:latest
        if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name earnfm$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME --mount type=bind,source=$PWD/$earn_fm_config_file,target=/app/config.json earnfm/fleetshare:latest); then
          echo -e "${GREEN}Container earnfm$UNIQUE_ID$i started successfully.${NOCOLOUR}"
        else
          echo -e "${RED}Failed to start container for EarnFM. Exiting..${NOCOLOUR}"
          exit 1
        fi
      else
        echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}EarnFM Fleetshare is not configured. Ignoring EarnFM Fleetshare..${NOCOLOUR}"
    fi
  fi

  # Starting NetYield container
  if [[ $NETYIELD_API_KEY ]]; then
    echo -e "${YELLOW}Starting NetYield container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull netyield/peer-client:latest
    fi
    mkdir -p $PWD/$netyield_data_folder/data$i
    sudo chmod -R 777 $PWD/$netyield_data_folder/data$i
    local NETYIELD_HOST_NAME=""
    if [[ -z "$proxy" ]]; then
      NETYIELD_HOST_NAME="--hostname $DEVICE_NAME$i"
    fi
    check_container_exists netyield$UNIQUE_ID$i netyield/peer-client:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name netyield$UNIQUE_ID$i $NETYIELD_HOST_NAME --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN --read-only --tmpfs /tmp:size=16m,mode=1777 --cap-drop ALL --security-opt no-new-privileges:true -e NETYIELD_API_KEY=$NETYIELD_API_KEY --mount type=bind,source=$PWD/$netyield_data_folder/data$i,target=/var/lib/netyield netyield/peer-client:latest); then
      echo -e "${GREEN}Container netyield$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for NetYield. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}NetYield API key is not configured. Ignoring NetYield..${NOCOLOUR}"
    fi
  fi

  # Starting Traffmonetizer container
  if [[ $TRAFFMONETIZER_TOKEN ]]; then
    echo -e "${YELLOW}Starting Traffmonetizer container..${NOCOLOUR}"
    if [ "$CPU_ARCH" == "aarch64" ] || [ "$CPU_ARCH" == "arm64" ]; then
      traffmonetizer_image="traffmonetizer/cli_v2:arm64v8"
    elif [ "$CPU_ARCH" == "armv7l" ]; then
      traffmonetizer_image="traffmonetizer/cli_v2:arm32v7"
    else
      traffmonetizer_image="--platform=linux/amd64 traffmonetizer/cli_v2:latest"
    fi
    # Image name without the platform option, as recorded by docker
    traffmonetizer_image_name="${traffmonetizer_image##* }"
    if [ "$container_pulled" = false ]; then
      sudo docker pull $traffmonetizer_image
    fi
    mkdir -p $PWD/$traffmonetizer_data_folder/data$i
    sudo chmod -R 777 $PWD/$traffmonetizer_data_folder/data$i
    traffmonetizer_env="-e HOME=/var/lib/tm"
    traffmonetizer_volume="--mount type=bind,source=$PWD/$traffmonetizer_data_folder/data$i,target=/var/lib/tm"
    check_container_exists traffmon$UNIQUE_ID$i $traffmonetizer_image_name
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name traffmon$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN $traffmonetizer_env $traffmonetizer_volume $traffmonetizer_image start accept --device-name $DEVICE_NAME$i --token $TRAFFMONETIZER_TOKEN); then
      echo -e "${GREEN}Container traffmon$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Traffmonetizer. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Traffmonetizer Token is not configured. Ignoring Traffmonetizer..${NOCOLOUR}"
    fi
  fi

  # Starting IdlePay container
  if [[ $IDLEPAY_KEY ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/idlepay/idlepay:latest
      if [ "$IDLEPAY_PROXY_MODE" = true ]; then
        echo -e "${YELLOW}Starting IdlePay container..${NOCOLOUR}"
        if [ ! -f "$proxies_file" ]; then
          echo -e "${RED}Proxies file $proxies_file does not exist. Exiting..${NOCOLOUR}"
          exit 1
        fi
        # IdlePay accepts only http and socks5 proxies, without the protocol prefix
        while IFS= read -r line || [[ -n "$line" ]]; do
          line=$(echo "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
          [[ -z "$line" || "$line" == \#* ]] && continue
          if [[ "$line" == http://* || "$line" == socks5://* ]]; then
            echo "${line#*://}" >> "$idlepay_proxies_file"
          fi
        done < "$proxies_file"
        if [ ! -s "$idlepay_proxies_file" ]; then
          echo -e "${RED}No http or socks5 proxies found in $proxies_file for IdlePay. Exiting..${NOCOLOUR}"
          exit 1
        fi
        mkdir -p $PWD/$idlepay_data_folder/data-proxy
        sudo chmod -R 777 $PWD/$idlepay_data_folder/data-proxy
        check_container_exists idlepay$UNIQUE_ID$i ghcr.io/idlepay/idlepay:latest
        if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name idlepay$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME --mount type=bind,source=$PWD/$idlepay_data_folder/data-proxy,target=/etc/idlepay --mount type=bind,source=$PWD/$idlepay_proxies_file,target=/proxies.txt,readonly --hostname $DEVICE_NAME$i -e IDLEPAY_KEY=$IDLEPAY_KEY -e IDLEPAY_DIRECT=off ghcr.io/idlepay/idlepay:latest); then
          echo -e "${GREEN}Container idlepay$UNIQUE_ID$i started successfully.${NOCOLOUR}"
        else
          echo -e "${RED}Failed to start container for IdlePay. Exiting..${NOCOLOUR}"
          exit 1
        fi
      fi
    fi
    if [ "$IDLEPAY_PROXY_MODE" != true ]; then
      echo -e "${YELLOW}Starting IdlePay container..${NOCOLOUR}"
      mkdir -p $PWD/$idlepay_data_folder/data$i
      sudo chmod -R 777 $PWD/$idlepay_data_folder/data$i
      local IDLEPAY_HOST_NAME=""
      if [[ -z "$proxy" ]]; then
        IDLEPAY_HOST_NAME="--hostname $DEVICE_NAME$i"
      fi
      check_container_exists idlepay$UNIQUE_ID$i ghcr.io/idlepay/idlepay:latest
      if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name idlepay$UNIQUE_ID$i $IDLEPAY_HOST_NAME --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN --mount type=bind,source=$PWD/$idlepay_data_folder/data$i,target=/etc/idlepay -e IDLEPAY_KEY=$IDLEPAY_KEY ghcr.io/idlepay/idlepay:latest); then
        echo -e "${GREEN}Container idlepay$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for IdlePay. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}IdlePay key is not configured. Ignoring IdlePay..${NOCOLOUR}"
    fi
  fi

  # Starting ProxyRack container
  if [[ $PROXYRACK_API ]]; then
    echo -e "${YELLOW}Starting Proxyrack container..${NOCOLOUR}"
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for ProxyRack. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'A-F0-9' | dd bs=1 count=64 2>/dev/null`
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
    if [ -f $proxyrack_file ] && proxyrack_uuid=$(sed "${i}q;d" $proxyrack_file);then
      if [[ $proxyrack_uuid ]];then
        echo $proxyrack_uuid
      else
        echo "Proxyrack UUID does not exist, creating UUID"
        proxyrack_uuid=$RANDOM_ID
        printf "%s\n" "$proxyrack_uuid" | tee -a $proxyrack_file
      fi
    else
      echo "Proxyrack UUID does not exist, creating UUID"
      proxyrack_uuid=$RANDOM_ID
      printf "%s\n" "$proxyrack_uuid" | tee -a $proxyrack_file
    fi

    check_container_exists proxyrack$UNIQUE_ID$i proxyrack/pop:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name proxyrack$UNIQUE_ID$i --platform=linux/amd64 $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart=always -e UUID=$proxyrack_uuid  -e DEVICE_NAME=$DEVICE_NAME$i -e API_KEY=$PROXYRACK_API proxyrack/pop:latest); then
      echo -e "${GREEN}Container proxyrack$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Proxyrack. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Proxyrack is not enabled. Ignoring Proxyrack..${NOCOLOUR}"
    fi
  fi

  # Starting ProxyBase container
  if [[ "$PROXYBASE_ACCOUNT_ID" ]]; then
    echo -e "${YELLOW}Starting Proxybase container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/proxybaseorg/peer-cli:latest
    fi
    check_container_exists proxybase$UNIQUE_ID$i ghcr.io/proxybaseorg/peer-cli:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name proxybase$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart=always ghcr.io/proxybaseorg/peer-cli:latest $PROXYBASE_ACCOUNT_ID $DEVICE_NAME$i); then
      echo -e "${GREEN}Container proxybase$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Proxybase. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Proxybase is not enabled. Ignoring Proxybase..${NOCOLOUR}"
    fi
  fi

  # Starting IPRoyals pawns container
  if [[ $IPROYALS_EMAIL && $IPROYALS_PASSWORD ]]; then
    echo -e "${YELLOW}Starting IPRoyals container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull iproyal/pawns-cli:latest
    fi
    check_container_exists pawns$UNIQUE_ID$i iproyal/pawns-cli:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name pawns$UNIQUE_ID$i --restart=on-failure:5 $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN iproyal/pawns-cli:latest -email=$IPROYALS_EMAIL -password=$IPROYALS_PASSWORD -device-name=$DEVICE_NAME$i -device-id=$DEVICE_NAME$i -accept-tos); then
      echo -e "${GREEN}Container pawns$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for IPRoyals. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}IPRoyals Email or Password is not configured. Ignoring IPRoyals..${NOCOLOUR}"
    fi
  fi

  # Starting Wipter container
  if [[ $WIPTER_EMAIL && $WIPTER_PASSWORD ]]; then
    echo -e "${YELLOW}Starting Wipter container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull ghcr.io/techroy23/docker-wipter:latest
    fi
    local WIPTER_HOST_NAME=""
    if [[ -z "$proxy" ]]; then
      WIPTER_HOST_NAME="--hostname $DEVICE_NAME$i"
    fi
    check_container_exists wipter$UNIQUE_ID$i ghcr.io/techroy23/docker-wipter:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name wipter$UNIQUE_ID$i $WIPTER_HOST_NAME --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN -e WIPTER_EMAIL=$WIPTER_EMAIL -e WIPTER_PASSWORD=$WIPTER_PASSWORD ghcr.io/techroy23/docker-wipter:latest); then
      echo -e "${GREEN}Container wipter$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Wipter. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Wipter Email or Password is not configured. Ignoring Wipter..${NOCOLOUR}"
    fi
  fi

  # Starting PacketShare container
  if [[ $PACKETSHARE_EMAIL && $PACKETSHARE_PASSWORD ]]; then
    echo -e "${YELLOW}Starting PacketShare container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull packetshare/packetshare:latest
    fi
    check_container_exists packetshare$UNIQUE_ID$i packetshare/packetshare:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name packetshare$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN packetshare/packetshare:latest -accept-tos -email=$PACKETSHARE_EMAIL -password=$PACKETSHARE_PASSWORD); then
      echo -e "${GREEN}Container packetshare$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for PacketShare. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}PacketShare Email or Password is not configured. Ignoring PacketShare..${NOCOLOUR}"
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
    check_container_exists depinext$UNIQUE_ID$i carbon2029/dockweb:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name depinext$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN $grass_env $gradient_env carbon2029/dockweb:latest); then
      echo -e "${GREEN}Container depinext$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Depin Extensions. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Depin Extensions are not configured. Ignoring Depin Extensions..${NOCOLOUR}"
    fi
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
      echo -e "${YELLOW}Starting Honeygain container..${NOCOLOUR}"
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
      check_container_exists honey$UNIQUE_ID$i $honeygain_image
      if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name honey$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart=always $honeygain_image -tou-accept -email $HONEYGAIN_EMAIL -pass $HONEYGAIN_PASSWORD -device $DEVICE_NAME$i); then
        echo -e "${GREEN}Container honey$UNIQUE_ID$i started successfully.${NOCOLOUR}"
        honeygain_count=$(($honeygain_count+1))
      else
        echo -e "${RED}Failed to start container for Honeygain. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Honeygain Email or Password is not configured. Ignoring Honeygain..${NOCOLOUR}"
    fi
  fi

  # Starting Peer2Profit container
  if [[ $PEER2PROFIT_EMAIL ]]; then
    echo -e "${YELLOW}Starting Peer2Profit container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull --platform=linux/amd64 enwaiax/peer2profit:latest
    fi
    check_container_exists peer2profit$UNIQUE_ID$i enwaiax/peer2profit:latest
    if CONTAINER_ID=$(sudo docker run -d --platform=linux/amd64 $WATCH_TOWER_LABEL --name peer2profit$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart always -e email=$PEER2PROFIT_EMAIL enwaiax/peer2profit:latest); then
      echo -e "${GREEN}Container peer2profit$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Peer2Profit. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Peer2Profit Email is not configured. Ignoring Peer2Profit..${NOCOLOUR}"
    fi
  fi

  # Starting AntGain container
  if [[ $ANTGAIN_API_KEY ]]; then
    echo -e "${YELLOW}Starting AntGain container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      if ! command -v uuidgen &> /dev/null; then
        echo -e "${RED}uuidgen is not installed. Attempting to install it...${NOCOLOUR}"
        sudo apt-get update && sudo apt-get -y install uuid-runtime
      fi
      sudo docker pull pinors/antgain-cli:latest
    fi
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for AntGain. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=$(uuidgen | tr '[:upper:]' '[:lower:]')
      if [ -f $antgain_file ]; then
        if ! grep -qF "$RANDOM_ID" "$antgain_file"; then
          break
        fi
      else
        break;
      fi
    done
    if [[ ! $RANDOM_ID ]]; then
      echo -e "${RED}Unable to install uuidgen automatically. Please install it manually and try again. Exiting...${NOCOLOUR}"
      exit 1;
    fi
    if [ -f $antgain_file ] && antgain_uuid=$(sed "${i}q;d" $antgain_file);then
      if [[ $antgain_uuid ]];then
        echo $antgain_uuid
      else
        echo "Antgain UUID does not exist, creating UUID"
        antgain_uuid=$RANDOM_ID
        printf "%s\n" "$antgain_uuid" | tee -a $antgain_file
      fi
    else
      echo "Antgain UUID does not exist, creating UUID"
      antgain_uuid=$RANDOM_ID
      printf "%s\n" "$antgain_uuid" | tee -a $antgain_file
    fi

    check_container_exists antgain$UNIQUE_ID$i pinors/antgain-cli:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name antgain$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart always -e ANTGAIN_API_KEY=$ANTGAIN_API_KEY -e ANTGAIN_DEVICE_ID=$antgain_uuid --no-healthcheck pinors/antgain-cli:latest run); then
      echo -e "${GREEN}Container antgain$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for AntGain. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}AntGain API is not configured. Ignoring AntGain..${NOCOLOUR}"
    fi
  fi

  # Starting WizardGain container
  if [[ $WIZARD_GAIN_EMAIL ]]; then
    echo -e "${YELLOW}Starting WizardGain container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull wizardgain/worker:latest
    fi
    check_container_exists wizardgain$UNIQUE_ID$i wizardgain/worker:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name wizardgain$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart always -e EMAIL=$WIZARD_GAIN_EMAIL wizardgain/worker:latest); then
      echo -e "${GREEN}Container wizardgain$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for WizardGain. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}WizardGain Email is not configured. Ignoring WizardGain..${NOCOLOUR}"
    fi
  fi

  # Starting PacketStream container
  if [[ $PACKETSTREAM_CID ]]; then
    echo -e "${YELLOW}Starting PacketStream container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull packetstream/psclient:latest
    fi
    check_container_exists packetstream$UNIQUE_ID$i packetstream/psclient:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name packetstream$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --restart always -e HTTP_PROXY="" -e HTTPS_PROXY="" -e CID=$PACKETSTREAM_CID packetstream/psclient:latest); then
      echo -e "${GREEN}Container packetstream$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for PacketStream. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}PacketStream CID is not configured. Ignoring PacketStream..${NOCOLOUR}"
    fi
  fi

  # Starting Proxylite container
  if [[ $PROXYLITE_USER_ID ]]; then
    echo -e "${YELLOW}Starting Proxylite container..${NOCOLOUR}"
    if [ "$container_pulled" = false ]; then
      sudo docker pull proxylite/proxyservice:latest
      check_container_exists dindproxylite$UNIQUE_ID$i
      if CONTAINER_ID=$(sudo docker run -d --name dindproxylite$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME --restart=always --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --mount type=bind,source=$(which docker),target=/usr/bin/docker --mount type=bind,source=$PWD,target=/proxylite --network none docker:cli /bin/sh -c 'cd /proxylite && chmod +x /proxylite/restart.sh && while true; do sleep 86400; /proxylite/restart.sh --restartProxylite; done'); then
         echo -e "${GREEN}Container dindproxylite$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for Proxylite restart. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
    check_container_exists proxylite$UNIQUE_ID$i proxylite/proxyservice:latest
    if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name proxylite$UNIQUE_ID$i $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME -e USER_ID=$PROXYLITE_USER_ID --restart=always proxylite/proxyservice:latest); then
      echo -e "${GREEN}Container proxylite$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Proxylite. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Proxylite is not configured. Ignoring Proxylite..${NOCOLOUR}"
    fi
  fi

  # Starting URnetwork container (meso-miner)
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
        API_RESPONSE=$(sudo docker run --rm $DNS_VOLUME docker:cli sh -c "wget -qO- --header='Content-Type: application/json' --post-data='{\"auth_code\": \"$UR_AUTH_TOKEN\"}' https://api.bringyour.com/auth/code-login")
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
        echo -e "${YELLOW}Starting URnetwork container..${NOCOLOUR}"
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
        check_container_exists urnetwork$UNIQUE_ID$i ghcr.io/urfoundation/meso-miner:latest
        if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name urnetwork$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME --cap-add=NET_ADMIN --cap-add=NET_RAW --sysctl net.ipv4.ip_forward=1 -e AUTH=authcode -e URNETWORK_PROFILE=auto -e URNETWORK_RAMLOGS=1 -e HOST_HOSTNAME=$DEVICE_NAME$i --mount type=bind,source="$PWD/$urnetwork_data_folder/data-proxy/.urnetwork",target=/root/.urnetwork --mount type=bind,source="$PWD/$ur_proxies_file",target=/app/proxy.txt --no-healthcheck ghcr.io/urfoundation/meso-miner:latest); then
          echo -e "${GREEN}Container urnetwork$UNIQUE_ID$i started successfully.${NOCOLOUR}"
        else
          echo -e "${RED}Failed to start container for URnetwork. Exiting..${NOCOLOUR}"
          exit 1
        fi
      fi
    fi
    if [ "$UR_NETWORK_PROXY_MODE" != true ]; then
      echo -e "${YELLOW}Starting URnetwork container..${NOCOLOUR}"
      # Per-instance data folder with its own copy of the JWT
      mkdir -p $PWD/$urnetwork_data_folder/data$i/.urnetwork
      sudo chmod -R 777 $PWD/$urnetwork_data_folder/data$i/.urnetwork
      if [ ! -f "$PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt" ]; then
        cp $PWD/$urnetwork_data_folder/data/.urnetwork/jwt $PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt
        echo -e "${GREEN}JWT copied to $PWD/$urnetwork_data_folder/data$i/.urnetwork/jwt${NOCOLOUR}"
      else
        echo -e "${YELLOW}JWT already exists in $PWD/$urnetwork_data_folder/data$i/.urnetwork. Skipping copy..${NOCOLOUR}"
      fi
      check_container_exists urnetwork$UNIQUE_ID$i ghcr.io/urfoundation/meso-miner:latest
      if CONTAINER_ID=$(sudo docker run -d $WATCH_TOWER_LABEL --name urnetwork$UNIQUE_ID$i --restart=always $NETWORK_TUN $LOGS_PARAM $DNS_VOLUME --cap-add=NET_ADMIN --cap-add=NET_RAW --sysctl net.ipv4.ip_forward=1 -e AUTH=authcode -e URNETWORK_PROFILE=auto -e URNETWORK_RAMLOGS=1 -e HOST_HOSTNAME=$DEVICE_NAME$i --mount type=bind,source="$PWD/$urnetwork_data_folder/data$i/.urnetwork",target=/root/.urnetwork --no-healthcheck ghcr.io/urfoundation/meso-miner:latest); then
        echo -e "${GREEN}Container urnetwork$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for URnetwork. Exiting..${NOCOLOUR}"
        exit 1
      fi
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}URnetwork Node is not enabled. Ignoring URnetwork..${NOCOLOUR}"
    fi
  fi

  # Starting Titan Network container
  if [[ $TITAN_HASH ]]; then
    if [ "$container_pulled" = false ]; then
      sudo docker pull nezha123/titan-edge:latest
      mkdir -p $PWD/$titan_data_folder/data$i
      sudo chmod -R 777 $PWD/$titan_data_folder/data$i
      titan_volume="--mount type=bind,source=$PWD/$titan_data_folder/data$i,target=/root/.titanedge"
      check_container_exists titan$UNIQUE_ID$i nezha123/titan-edge:latest
      if CONTAINER_ID=$(sudo  docker run -d $WATCH_TOWER_LABEL --name titan$UNIQUE_ID$i --restart=always $LOGS_PARAM $DNS_VOLUME $NETWORK_TUN $titan_volume nezha123/titan-edge:latest); then
        echo -e "${GREEN}Container titan$UNIQUE_ID$i started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for Titan Network. Exiting..${NOCOLOUR}"
        exit 1
      fi
      sleep 5
      sudo docker run --rm -it $titan_volume nezha123/titan-edge:latest bind --hash=$TITAN_HASH https://api-test1.container1.titannet.io/api/v2/device/binding
      echo -e "${GREEN}The current script is designed to support only a single device for the Titan Network. Please create a new folder, download the InternetIncome script, and add the appropriate hash for the new device.${NOCOLOUR}"
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Titan Network Hash is not configured. Ignoring Titan Network..${NOCOLOUR}"
    fi
  fi

  # Starting Earnapp container
  if [ "$EARNAPP" = true ]; then
    echo -e "${YELLOW}Starting Earnapp container..${NOCOLOUR}"
    echo -e "${GREEN}Copy the following node url and paste in your earnapp dashboard${NOCOLOUR}"
    echo -e "${GREEN}You will also find the urls in the file $earnapp_file in the same folder${NOCOLOUR}"
    for loop_count in {1..500}; do
      if [ "$loop_count" -eq 500 ]; then
        echo -e "${RED}Unique UUID cannot be generated for Earnapp. Exiting..${NOCOLOUR}"
        exit 1
      fi
      RANDOM_ID=`cat /dev/urandom | LC_ALL=C tr -dc 'a-f0-9' | dd bs=1 count=32 2>/dev/null`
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
      sudo docker pull fazalfarhan01/earnapp:lite
    fi
    mkdir -p $PWD/$earnapp_data_folder/data$i
    sudo chmod -R 777 $PWD/$earnapp_data_folder/data$i
    if [ -f $earnapp_file ] && uuid=$(sed "${i}q;d" $earnapp_file | grep -o 'https[^[:space:]]*'| sed 's/https:\/\/earnapp.com\/r\///g');then
      if [[ $uuid ]];then
        echo $uuid
      else
        echo "UUID does not exist, creating UUID"
        uuid=sdk-node-$RANDOM_ID
        printf "$date_time https://earnapp.com/r/%s\n" "$uuid" | tee -a $earnapp_file
      fi
    else
      echo "UUID does not exist, creating UUID"
      uuid=sdk-node-$RANDOM_ID
      printf "$date_time https://earnapp.com/r/%s\n" "$uuid" | tee -a $earnapp_file
    fi

    check_container_exists earnapp$UNIQUE_ID$i fazalfarhan01/earnapp:lite
    if CONTAINER_ID=$(sudo docker run -d --health-interval=24h $WATCH_TOWER_LABEL --name earnapp$UNIQUE_ID$i $LOGS_PARAM $DNS_VOLUME --restart=always $NETWORK_TUN --mount type=bind,source=$PWD/$earnapp_data_folder/data$i,target=/etc/earnapp -e EARNAPP_UUID=$uuid fazalfarhan01/earnapp:lite); then
      echo -e "${GREEN}Container earnapp$UNIQUE_ID$i started successfully.${NOCOLOUR}"
    else
      echo -e "${RED}Failed to start container for Earnapp. Exiting..${NOCOLOUR}"
      exit 1
    fi
  else
    if [[ "$container_pulled" == false && "$ENABLE_LOGS" == true ]]; then
      echo -e "${ORANGE}Earnapp is not enabled. Ignoring Earnapp..${NOCOLOUR}"
    fi
  fi

  # Starting Watchtower container to auto-update containers that use the latest tag
  if [ "$AUTO_UPDATE_CONTAINERS" = true ]; then
    if [ "$container_pulled" = false ]; then
      echo -e "${YELLOW}Starting Internet Income Watchtower container..${NOCOLOUR}"
      sudo docker pull ghcr.io/nicholas-fedor/watchtower:nightly
      check_container_exists internetincomewatchtower$UNIQUE_ID
      if CONTAINER_ID=$(sudo docker run -d --name internetincomewatchtower$UNIQUE_ID $LOGS_PARAM $DNS_VOLUME --restart=always -e WATCHTOWER_CLEANUP=true --mount type=bind,source=/var/run/docker.sock,target=/var/run/docker.sock --no-healthcheck ghcr.io/nicholas-fedor/watchtower:nightly --scope $UNIQUE_ID --interval 86400); then
        echo -e "${GREEN}Container internetincomewatchtower$UNIQUE_ID started successfully.${NOCOLOUR}"
      else
        echo -e "${RED}Failed to start container for Watchtower. Exiting..${NOCOLOUR}"
        exit 1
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
  echo -e "To install Docker and its dependencies, please run the following command\n"
  echo -e "${YELLOW}sudo bash internetIncome.sh --install${NOCOLOUR}\n"
  exit 1
fi

if [[ "$1" == "--start" ]]; then
  echo -e "\n\nStarting.."

  # Check if the required files are present
  for required_file in "${required_files[@]}"; do
    if [ ! -f "$required_file" ]; then
      echo -e "${RED}Required file $required_file does not exist, exiting..${NOCOLOUR}"
      exit 1
    fi
  done

  for file in "${files_to_be_removed[@]}"; do
    if [ -f "$file" ]; then
      echo -e "${RED}File $file still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  for folder in "${folders_to_be_removed[@]}"; do
    if [ -d "$folder" ]; then
      echo -e "${RED}Folder $folder still exists, there might be containers still running. Please stop them and delete before running the script. Exiting..${NOCOLOUR}"
      echo -e "To stop and delete containers run the following command\n"
      echo -e "${YELLOW}sudo bash internetIncome.sh --delete${NOCOLOUR}\n"
      exit 1
    fi
  done

  # Remove special characters ^M from properties file
  sed -i 's/\r//g' $properties_file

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

  # Setting default username and password for browser containers (Ebesucher and Adnade)
  if [[ ! $BROWSER_USERNAME ]]; then
    echo -e "${RED}Browser username is not configured. Using default username ${NOCOLOUR}internetincome"
    BROWSER_USERNAME=internetincome
  fi
  if [[ ! $BROWSER_PASSWORD ]]; then
    echo -e "${RED}Browser password is not configured. Using default password ${NOCOLOUR}internetincome"
    BROWSER_PASSWORD=internetincome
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

  if [ "$USE_PROXIES" = true ]; then
    echo -e "${GREEN}USE_PROXIES is enabled, using proxies..${NOCOLOUR}"
    if [ ! -f "$proxies_file" ]; then
      echo -e "${RED}Proxies file $proxies_file does not exist, exiting..${NOCOLOUR}"
      exit 1
    fi

    # Remove special character ^M and trim space from proxies file
    sed -i 's/\r//g' $proxies_file
    sed -i 's/^[ \t]*//;s/[ \t]*$//' $proxies_file
    validate_proxies

    if [ "$TUN_CONTAINER_REQUIRED" = true ]; then
      i=0;
      while IFS= read -r line || [ -n "$line" ]; do
        if [[ "$line" =~ ^[^#].* ]]; then
          i=`expr $i + 1`
          start_containers "$i" "$line"
        fi
      done < $proxies_file
    else
      echo -e "${YELLOW}Only proxy mode apps are enabled. No tun containers are needed, starting with direct connection. Proxy mode apps read the proxies file themselves..${NOCOLOUR}"
      start_containers
    fi
  else
    echo -e "${RED}USE_PROXIES is disabled, using direct internet connection..${NOCOLOUR}"
    start_containers
  fi
  # Remove Process file
  rm $process_id_file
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
    for i in `cat $networks_file`; do
      sudo docker network rm $i
    done
    # Delete network file
    rm $networks_file
  fi

  # Delete files
  for file in "${files_to_be_removed[@]}"; do
    if [ -f "$file" ]; then
      rm $file
    fi
  done

  # Delete files for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source="$PWD",target=/output docker:cli sh -c 'for file in "$@"; do if [ -f "/output/$file" ]; then rm "/output/$file"; fi; done' sh "${files_to_be_removed[@]}"

  # Delete folders
  folders_to_be_removed+=("${files_to_be_removed[@]}")
  for folder in "${folders_to_be_removed[@]}"; do
    if [ -d "$folder" ]; then
      rm -Rf $folder;
    fi
  done

  # Delete folders for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source="$PWD",target=/output docker:cli sh -c 'for folder in "$@"; do if [ -d "/output/$folder" ]; then rm -rf "/output/$folder"; fi; done' sh "${folders_to_be_removed[@]}"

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
    read -r -t 60 CHOICE </dev/tty
    if [ $? -ne 0 ]; then
      echo -e "${RED}No response within 60 seconds. Skipping stale container deletion.${NOCOLOUR}"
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
  sudo docker run --rm --mount type=bind,source="$PWD",target=/output docker:cli sh -c 'for file in "$@"; do if [ -f "/output/$file" ]; then rm "/output/$file"; fi; done' sh "${back_up_files[@]}"

  # Delete backup folders
  back_up_folders+=("${back_up_files[@]}")
  for folder in "${back_up_folders[@]}"; do
    if [ -d "$folder" ]; then
      rm -Rf $folder;
    fi
  done

  # Delete backup folders for Docker-in-Docker
  sudo docker run --rm --mount type=bind,source="$PWD",target=/output docker:cli sh -c 'for folder in "$@"; do if [ -d "/output/$folder" ]; then rm -rf "/output/$folder"; fi; done' sh "${back_up_folders[@]}"
  exit 0
fi

echo -e "Valid options are: ${RED}--start${NOCOLOUR}, ${RED}--delete${NOCOLOUR}, ${RED}--deleteBackup${NOCOLOUR}"
