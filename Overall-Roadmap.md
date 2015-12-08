# OVERALL ROADMAP
This page outlines the project-wide roadmap for Mistify and as with any roadmap is constantly evolving.

# 2015 (Q1 - Q3)

* Add user namespace support into Docker (Complete)

* Testing using zfs_allow as initial pathway for ZoL delegation (Complete)

* Integrate Docker and Image sub-agents with image service (Complete)
 
* Plan new ZFS namespaces (Complete)

* Begin fill In / Enhance API endpoints (Complete)

* Implement new ZFS namespaces (Complete)

* Replace ZFS zone code with namespace checks (kernel) (Complete)

* Replace ZFS zone code with namespace checks (ZoL) (Complete)

* Move to new libzfs core API (In Progress, 11/20/15)

# Remainder of 2015
* Implement mounting of ZFS datasets to namespaces (12/04/2015)

* Modify namespace implementation to eliminate Go patching (12/18/2015)

* Address ZoL Container Integration Security Issues  
  * Check privileges/capabilities for non-root users (currently have full access)
  * Implement support for delegation of ZFS datasets to users/groups
  * Implement user namespace support to allow containers with remapped UID/GID
ranges (including UID 0)

* Establish easily bootable/build-able DEV instance of Mistify

* Automated publishing (ISO/Vagrant Images/ Toolchain / Dev Image / Go Services) 

* Separate out Go services to improve testing and build time

# 2016 Projected Goals

* Upstreaming ZFS Container Integration
  * Facilitate upstreaming - Generalize namespace implementation in lieu of patch sets
  * ZFS upstream approach/execution
  * ZoL upstream approach/execution
  * Linux kernel upstream approach/execution
    
* Automated integration testing for:
  * ZFS changes
  * ZoL changes
  * Linux kernel changes

* Enhance ZoL resiliency (starting with I/O Timeouts)

* ZoL - Additional resiliency items

* Stream ZFS snapshots for backups. Possibly to a “centralized backup service” (that probably runs in containers itself) or to another hypervisor

* Establish permanent production environment

* Determine initial network architecture

* Containerize additional services

* Finalize initial network topography

* Add users/project to the Data model

* Migrate data storage to Postgres (single instance inside container)

* ipv6 - Begin impact analysis of current platform and make changes as soon as possible to facilitate ipv6 throughout the Mistify platform. Our preferred approach here would be to remove ipv4 support at the kernel level to ensure adoption across the platform.

* VxLAN, second network mode per project/vm.  This requires a sub-agent.

* Support metadata in data store

* Implement final container solution

* ZoL - Additional resiliency items

* NOVM investigation for sub-agent. “lightweight” KVM

* inter-cell management. If a single cell (cluster) is between 1K and 10k nodes, how to communicate and orchestrate across cells within a larger cluster. this dovetails in Mesos / Vapor.io / Apcera and similar orchestration systems

* simplified logging integration for containers, so app developers can plug into existing logging automagically

