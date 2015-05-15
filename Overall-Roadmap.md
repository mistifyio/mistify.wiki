# OVERALL ROADMAP
This page outlines the project-wide roadmap for Mistify and as with any roadmap is constantly evolving.

# 2015 (Q1 - Q3)

* Add user namespace support into Docker (5/22/2015)

* Testing using zfs_allow as initial pathway for ZoL delegation (5/22/2015)

* Determine initial network architecture (5/22/2015)

* Integrate Docker and Image sub-agents with image service (5/22/2015)
 
* Plan new ZFS namespaces (6/5/2015)

* Begin fill In / Enhance API endpoints (6/5/2015)

* Implement new ZFS namespaces (6/19/2015)

* Containerize additional services (6/19/2015)

* Begin adding resiliency model for internal services (some will be simple and are already mapped out, some, like Postgres, will be more complicated) (6/19/2015)

* Finalize initial network topography (7/3/2015)

* Replace ZFS zone code with namespace checks (kernel) (7/3/2015)

* Add users/project to the Data model (7/3/2015)

* Replace ZFS zone code with namespace checks (ZoL) (7/17/2015)

* Migrate data storage to Postgres (single instance inside container) (7/17/2015)

* Move to new libzfs core API (7/31/2015)

* Enhance ZoL resiliency (I/O Timeouts) (8/14/2015)

# Remainder of 2015

* ipv6 - Begin impact analysis of current platform and make changes as soon as possible to facilitate ipv6 throughout the Mistify platform. Our preferred approach here would be to remove ipv4 support at the kernel level to ensure adoption across the platform.

* VxLAN, second network mode per project/vm.  This requires a sub-agent.

* Support metadata in data store

* Implement final container solution

* ZoL - Additional resiliency items

* NOVM investigation for sub-agent. “lightweight” KVM

* stream ZFS snapshots for backups. Possibly to a “centralized backup service” (that probably runs in containers itself) or to another hypervisor

* inter-cell management. If a single cell (cluster) is between 1K and 10k nodes, how to communicate and orchestrate across cells within a larger cluster. this dovetails in Mesos / Vapor.io / Apcera and similar orchestration systems

* simplified logging integration for containers, so app developers can plug into existing logging automagically


