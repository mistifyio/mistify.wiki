# Lochness Quick Start

## Objective

To setup and boot a 3 node mistify-os/lochness cluster and demonstrate creation
of guest virtual machines.

An asciicast of these steps can be found [here](./files/mistify-demo.asciicast)
and is playable using [asciinema](https://asciinema.org/docs/installation).

## Process

Setting up a lochness cluster is broken up into two main steps, setting up the
etcd cluster and setting up the lochness *cluster-services*.

### Files / Scripts

All the files used here are available from this wiki through these links:

| File | Link |
| ---- | ---- |
| Guest Config Setup | [guest-setup.sh](./files/guest-setup.sh) |
| HV VM Network Setup | [ifup](./files/ifup) |
| HV Host Network Setup | [net.sh](./files/net.sh) |
| Node0 Script | [node0.sh](./files/node0.sh) |
| Node1&2 Script | [node](./files/node) |
| HV Node HW Info | [nodes.sh](./files/nodes.sh) |
| Rootfs Image | [initrd.mistify](https://github.com/mistifyio/mistify-os/releases/download/20150527/initrd.mistify) |
| Kernel Image | [bzImage.mistify](https://github.com/mistifyio/mistify-os/releases/download/20150527/bzImage.mistify) |

### Setup and etcd cluster

The etcd cluster is setup by first using a temporary etcd cluster on `node0` and
using it to have the remaining nodes, `node1` and `node2`, auto-configure
themselves. Nodes 1&2 will setup the permanent etcd cluster between themselves,
and `node0` will then join that cluster. The high level steps to accomplish this
are:

1. Ensure a zpool exists for VMs
1. Boot `node0`: `zfs destroy tank/mistify/hv0; ./node0.sh reset`
1. Setup cluster using a temporary single node etcd cluster: `/root/cluster-init.sh` from inside `node0`
1. Boot `node1` and `node2`
1. Nodes 1 & 2 will create the permanent etcd cluster
1. `node0` dumps the current etcd cluster data to a backup file
1. `node0` destroys temporary etcd cluster and joins the permanent cluster
1. `node0` restores the cluster data using the dumped contents

### Setup lochness cluster-services

The cluster now needs to set up and start a few lochness services that are
tasked with processing user request for guest actions (`waheela`), processing
said guest actions (`dover`), and selecting the host hypervisor for a new guest
(`loveland`). These services can be run on any host, but for simplicity we will
run them on `node0`.

`cluster-init.sh` is only tasked with setting up the etcd cluster and its nodes.
We now have to setup the services necessary for lochness to be able to
create/delete/start/stop guests. These services are what we term *cluster
services*, services were one or few run throughout the cluster on any
configured node. The *cluster services* differ from *node services* in that
each *node service* runs on **each individual node**. The list of services are:

#### Node Services

- etcd (full member or proxy)
- mistify-agent (and subagents)
- kappa
- cherufe (not used yet)
- heartbeat

#### Cluster Services

- beanstalkd
- enfield
- dobharchu & dhcpd
- waheela
- grootslang
- loveland
- dover
- named
- tftpd

#### Grootslang

grootslang is the service that manages hypervisor configs including ip address,
uuid/hostname, and *cluster-services* to run. We need to set it up on `node0`
by using `etcdctl` in `node0`.

```sh
ssh hv0 'etcdctl set /lochness/hypervisors/$(hostname)/config/grootslang true'
```

`kappad` will notice the change in config and start the `grootslang`
service, this can be verified by running `systemctl status grootslang.service`.

#### Remaining Services

The remaining *cluster-services* can be configured from outside the cluster
nodes using the operator cli application `hv`. `hv` is used to connect to
`grootslang` and setup/modify nodes.

```sh
# node0's uuid/hostname
id='02a50ae3-8be4-4e2a-8116-d4b09c0b89b3'
hv config modify -s http://192.168.200.200:17000 $id '{"beanstalkd":"true"}'
hv config modify -s http://192.168.200.200:17000 $id '{"dover":"true","loveland":”true”,"waheela":"true"}'
```

## Virtual Machines

In order to get guest virtual machines running the guest configuration must be
setup. This includes networks, subnets, flavors and firewall rules (firewall is
not currently used). The `guest-setup.sh` test script has an initial configuration to
start off with and will be run on one of the nodes so that a guest can be
placed on it. `guest-setup.sh` will print an example call to `guest` to create a
new vm guest.

```sh
ssh root@192.168.200.201 < guest-setup.sh
...
guest create -s http://192.168.200.200:18000 '{"flavor":"a59b540a-6b49-4284-a955-43238bc1c928","fwgroup":"e6d012e9-d845-4c72-a4ce-3a2fcd159f89","network":"6daea4b6-95d0-42a8-bbe0-612ed3396235","mac":"A4:75:C1:6B:E3:40"}'
```

### Note:

Guest source image fetching is hard-coded to be retrieved from
`builds.mistify.io/guest-images`, which has a *very* slow uplink. It is
recommended to mirror the files locally on the network/hv-vms-host, using
`python -m SimpleHTTPServer 80` works well. And then to statically set the ip
address of the image host in the `/etc/hosts` file:

```sh
for ip in 200 201 202; do
echo '192.168.200.1 builds.mistify.io' | ssh root@192.168.200.$ip tee -a /etc/hosts
done
```

### Guest CLI

The `guest` cli application is synonymous to the `hv` application, it is used to
configure guests and to run actions on guests. All `guest` invocations will
return a `job-id` which can be used later with the `guest job` subcommand to
retrieve status/information of the action requested.

Everything should be in place to manage guests. Run `guests -h` to see a list of
actions to take, start with `create` (using the example printed from before) and
then `start`.
