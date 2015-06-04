#!/bin/bash
set -e

FID=`uuidgen`
etcdctl set /lochness/flavors/$FID/metadata '{"id":"'$FID'","memory":512,"disk":1024,"cpu":1,"image":"FreeBSD-10.0-STABLE-amd64-20140822-r270340.zfs.gz"}'
FID=`uuidgen`
etcdctl set /lochness/flavors/$FID/metadata '{"id":"'$FID'","memory":512,"disk":1024,"cpu":1,"image":"ubuntu-14.04-server-mistify-amd64-disk1.zfs"}'
FID=`uuidgen`
etcdctl set /lochness/flavors/$FID/metadata '{"id":"'$FID'","memory":512,"disk":1024,"cpu":1,"image":"CentOS-7-x86_64-Mistify-20140826_02.zfs"}'

HID=$(hostname)

SID=`uuidgen`
etcdctl set /lochness/subnets/$SID/metadata '{"id":"'$SID'","cidr":"192.168.100.0/24","start":"192.168.100.10","end":"192.168.100.200","gateway":"192.168.100.1"}'
etcdctl set /lochness/hypervisors/$HID/subnets/$SID br0

NID=`uuidgen`
etcdctl set /lochness/networks/$NID/metadata '{"id":"'$NID'"}'
etcdctl set /lochness/networks/$NID/subnets/$SID $SID

FWID=`uuidgen`
etcdctl set /lochness/fwgroups/$FWID/metadata '{"id":"'$FWID'","rules":[{"source":"192.168.1.0/24","portStart":80,"portEnd":80,"protocol":"tcp","action":"allow"},{"group":"'$FWID'","portStart":22,"portEnd":22,"protocol":"tcp","action":"allow"}]}'

printf "\n\nEnvironment Setup\n"
flavor="$FID"
subnet="$SID"
network="$NID"
firewall="$FWID"
echo flavor="$FID"
echo subnet="$SID"
echo network="$NID"
echo firewall="$FWID"
echo
cat <<EOF
guest create -s http://192.168.200.200:18000 '{"flavor":"$flavor","fwgroup":"$firewall","network":"$network","mac":"A4:75:C1:6B:E3:40"}'
EOF
