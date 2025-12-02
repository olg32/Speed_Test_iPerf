#!/bin/bash

# Define variables
INTERFACE1="ens19"
IP1="10.0.1.1"
INTERFACE2="ens20"
IP2="10.0.2.1"
INTERFACE3="ens21"
IP3="10.0.3.1"
INTERFACE4="ens22"
IP4="10.0.4.1"
INTERFACE5="ens23"
IP5="10.0.5.1"
INTERFACE6="enp2s1"
IP6="10.0.6.1"
INTERFACE7="ens2s2"
IP7="10.0.7.1"

# Show current connection name
CONNECTION1=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE1 | cut -d: -f1)
CONNECTION2=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE2 | cut -d: -f1)
CONNECTION3=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE3 | cut -d: -f1)
CONNECTION4=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE4 | cut -d: -f1)
CONNECTION5=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE5 | cut -d: -f1)
CONNECTION6=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE6 | cut -d: -f1)
CONNECTION7=$(nmcli -t -f NAME,DEVICE con show | grep $INTERFACE7 | cut -d: -f1)

# Modify the IP address
nmcli con mod "$CONNECTION1" ipv4.addresses "$IP1/24"
nmcli con mod "$CONNECTION2" ipv4.addresses "$IP2/24"
nmcli con mod "$CONNECTION3" ipv4.addresses "$IP3/24"
nmcli con mod "$CONNECTION4" ipv4.addresses "$IP4/24"
nmcli con mod "$CONNECTION5" ipv4.addresses "$IP5/24"
nmcli con mod "$CONNECTION6" ipv4.addresses "$IP6/24"
nmcli con mod "$CONNECTION7" ipv4.addresses "$IP7/24"

# Set manual IP (disable DHCP)
nmcli con mod "$CONNECTION1" ipv4.method manual
nmcli con mod "$CONNECTION2" ipv4.method manual
nmcli con mod "$CONNECTION3" ipv4.method manual
nmcli con mod "$CONNECTION4" ipv4.method manual
nmcli con mod "$CONNECTION5" ipv4.method manual
nmcli con mod "$CONNECTION6" ipv4.method manual
nmcli con mod "$CONNECTION7" ipv4.method manual

# Apply the changes
nmcli con down "$CONNECTION1"
nmcli con up "$CONNECTION1"
nmcli con down "$CONNECTION2"
nmcli con up "$CONNECTION2"
nmcli con down "$CONNECTION3"
nmcli con up "$CONNECTION3"
nmcli con down "$CONNECTION4"
nmcli con up "$CONNECTION4"
nmcli con down "$CONNECTION5"
nmcli con up "$CONNECTION5"
nmcli con down "$CONNECTION6"
nmcli con up "$CONNECTION6"
nmcli con down "$CONNECTION7"
nmcli con up "$CONNECTION7"


echo "Updated IP of $INTERFACE1 to $IP1 using NetworkManager."
echo "Updated IP of $INTERFACE2 to $IP2 using NetworkManager."
echo "Updated IP of $INTERFACE3 to $IP3 using NetworkManager."
echo "Updated IP of $INTERFACE4 to $IP4 using NetworkManager."
echo "Updated IP of $INTERFACE5 to $IP5 using NetworkManager."
echo "Updated IP of $INTERFACE6 to $IP6 using NetworkManager."
echo "Updated IP of $INTERFACE7 to $IP7 using NetworkManager."