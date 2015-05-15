# ZFS ROADMAP

This page outlines the roadmap for implementing and stabilizing ZoL within Mistify.  The items here are a subset of those listed in the [overall roadmap](https://github.com/mistifyio/docs/wiki/Overall-Roadmap).


#2015 (Q1 - Q3)
* Add user namespace support into Docker (5/8/2015)

* Testing using zfs_allow as initial pathway for ZoL delegation (5/22/2015)

* Plan new ZFS namespaces (6/5/2015)

* Implement new ZFS namespaces (6/19/2015)

* Replace ZFS zone code with namespace checks (kernel) (7/3/2015)

* Replace ZFS zone code with namespace checks (ZoL) (7/17/2015)

* Move to new libzfs core API (7/31/2015)

* Enhance ZoL resiliency (I/O Timeouts) (8/14/2015)

# Remainder of 2015

* ZoL - Additional resiliency items

* Stream ZFS snapshots for backups. Possibly to a “centralized backup service” (that probably runs in containers itself) or to another hypervisor