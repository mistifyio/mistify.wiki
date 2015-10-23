# ZFS ROADMAP

This page outlines the roadmap for implementing and stabilizing ZoL within Mistify.  The items here are a subset of those listed in the [overall roadmap](https://github.com/mistifyio/docs/wiki/Overall-Roadmap).


#2015 (Q1 - Q3)
* Add user namespace support into Docker (Complete)

* Testing using zfs_allow as initial pathway for ZoL delegation (Complete)

* Plan new ZFS namespaces (Complete)

* Implement new ZFS namespaces (Complete)

* Replace ZFS zone code with namespace checks (kernel) (Complete)

* Replace ZFS zone code with namespace checks (ZoL) (Complete)

* Move to new libzfs core API (In Progress, 11/20/2015)



# Remainder of 2015
* Implement mounting of ZFS datasets to namespaces (12/04/2015)

* Modify namespace implementation to eliminate Go patching (12/18/2015)

# Project 2016 ZFS Roadmap
* Enhance ZoL resiliency (starting with I/O Timeouts) (8/14/2015)

* ZoL - Additional resiliency items

* Stream ZFS snapshots for backups. Possibly to a “centralized backup service” (that probably runs in containers itself) or to another hypervisor