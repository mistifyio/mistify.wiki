#!/bin/bash

source $(dirname $0)/nodes.sh
n=0
uuid=${quuids[$n]}
mac=${macs[$n]}

set -x
truncate -s0 hv$n
qemu-img create -f qcow2 hv$n 10G

qemu-system-x86_64 \
	-kernel bzImage.mistify \
	-initrd initrd.mistify \
	-append "ramdisk_size=$((800*1024)) keepinitrd rw mistify.network=testing mistify.zfs=auto zfs=auto console=ttyS0 mistify.debug/test/not-for-prod.ip=0.0.0.0/24" \
	-nographic \
	-cpu host -smp 2 \
	-machine accel=kvm \
	-global isa-fdc.driveA= \
	-drive if=virtio,file=hv$n,cache=none,format=qcow2 \
	-m 4096 \
	-uuid $uuid \
	-netdev type=tap,id=net0,script=$PWD/ifup,downscript=/bin/true -device e1000,netdev=net0,mac=$mac,id=nic1
